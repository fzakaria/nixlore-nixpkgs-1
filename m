From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Sat, 25 Jan 2025 13:50:31 +0000
Message-ID: <375774.c2613972338@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2613972338
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all the status of the failed packages.

TL;DR only python312Packages.stable-baselines3 is ok on master, but it was broken 2 days ago. I bet a rebase would fix it.


| PACKAGE                                            | STATUS               | URL                                                                              |
| --------------------                               | -------------------- | --------------------                                                             |
| bambu-studio                                       | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/bambu-studio.x86_64-linux/all          |
| bambu-studio.debug                                 | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/bambu-studio.debug.x86_64-linux/all    |
| caffe                                              | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/caffe.x86_64-linux/all                 |
| caffe.bin                                          | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/caffe.bin.x86_64-linux/all             |
| citrix_workspace                                   | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/citrix_workspace.x86_64-linux/all      |
| deeptools                                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/deeptools.x86_64-linux/all             |
| mathematica                                        | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/mathematica.x86_64-linux/all           |
| mathematica-cuda                                   | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/mathematica-cuda.x86_64-linux/all      |
| mathematica-webdoc                                 | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/mathematica-webdoc.x86_64-linux/all    |
| mathematica-webdoc-cuda                            | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/mathematica-webdoc-cuda.x86_64-linux/all |
| obs-studio-plugins.advanced-scene-switcher         | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/obs-studio-plugins.advanced-scene-switcher.x86_64-linux/all |
| otb                                                | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/otb.x86_64-linux/all                   |
| private-gpt                                        | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/private-gpt.x86_64-linux/all           |
| python312Packages.aplpy                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.aplpy.x86_64-linux/all |
| python312Packages.bsuite                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.bsuite.x86_64-linux/all |
| python312Packages.catboost                         | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.catboost.x86_64-linux/all |
| python312Packages.cufflinks                        | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.cufflinks.x86_64-linux/all |
| python312Packages.dask-image                       | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.dask-image.x86_64-linux/all |
| python312Packages.docling-ibm-models               | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.docling-ibm-models.x86_64-linux/all |
| python312Packages.halide                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.halide.x86_64-linux/all |
| python312Packages.hvplot                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.hvplot.x86_64-linux/all |
| python312Packages.intake                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.intake.x86_64-linux/all |
| python312Packages.lime                             | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.lime.x86_64-linux/all |
| python312Packages.niworkflows                      | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.niworkflows.x86_64-linux/all |
| python312Packages.opensfm                          | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.opensfm.x86_64-linux/all |
| python312Packages.orange3                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.orange3.x86_64-linux/all |
| python312Packages.private-gpt                      | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.private-gpt.x86_64-linux/all |
| python312Packages.pvextractor                      | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.pvextractor.x86_64-linux/all |
| python312Packages.rerun-sdk                        | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.rerun-sdk.x86_64-linux/all |
| python312Packages.skytemple-ssb-debugger           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.skytemple-ssb-debugger.x86_64-linux/all |
| python312Packages.spectral-cube                    | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.spectral-cube.x86_64-linux/all |
| python312Packages.stable-baselines3                | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.stable-baselines3.x86_64-linux/all |
| python312Packages.stytra                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.stytra.x86_64-linux/all |
| python312Packages.sumo                             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.sumo.x86_64-linux/all |
| python313Packages.aigpy                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.aigpy.x86_64-linux/all |
| python313Packages.auditok                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.auditok.x86_64-linux/all |
| python313Packages.ax-platform                      | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.ax-platform.x86_64-linux/all |
| python313Packages.catboost                         | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.catboost.x86_64-linux/all |
| python313Packages.compressai                       | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.compressai.x86_64-linux/all |
| python313Packages.cufflinks                        | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.cufflinks.x86_64-linux/all |
| python313Packages.dask-image                       | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.dask-image.x86_64-linux/all |
| python313Packages.detectron2                       | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.detectron2.x86_64-linux/all |
| python313Packages.experiment-utilities             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.experiment-utilities.x86_64-linux/all |
| python313Packages.explorerscript                   | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.explorerscript.x86_64-linux/all |
| python313Packages.gradio                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.gradio.x86_64-linux/all |
| python313Packages.gradio-client                    | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.gradio-client.x86_64-linux/all |
| python313Packages.gradio-pdf                       | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.gradio-pdf.x86_64-linux/all |
| python313Packages.gruut                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.gruut.x86_64-linux/all |
| python313Packages.halide                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.halide.x86_64-linux/all |
| python313Packages.hvplot                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.hvplot.x86_64-linux/all |
| python313Packages.intake                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.intake.x86_64-linux/all |
| python313Packages.k-diffusion                      | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.k-diffusion.x86_64-linux/all |
| python313Packages.layoutparser                     | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.layoutparser.x86_64-linux/all |
| python313Packages.manim                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.manim.x86_64-linux/all |
| python313Packages.manim-slides                     | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.manim-slides.x86_64-linux/all |
| python313Packages.orange3                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.orange3.x86_64-linux/all |
| python313Packages.pydub                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pydub.x86_64-linux/all |
| python313Packages.rerun-sdk                        | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.rerun-sdk.x86_64-linux/all |
| python313Packages.skytemple-dtef                   | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.skytemple-dtef.x86_64-linux/all |
| python313Packages.skytemple-files                  | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.skytemple-files.x86_64-linux/all |
| python313Packages.skytemple-ssb-debugger           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.skytemple-ssb-debugger.x86_64-linux/all |
| python313Packages.unstructured-inference           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.unstructured-inference.x86_64-linux/all |
| python313Packages.wagtail-localize                 | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.wagtail-localize.x86_64-linux/all |
| rtabmap                                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/rtabmap.x86_64-linux/all               |
| skytemple                                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/skytemple.x86_64-linux/all             |
| wolfram-engine                                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/wolfram-engine.x86_64-linux/all        |
| wolfram-notebook                                   | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/wolfram-notebook.x86_64-linux/all      |
| xpraWithNvenc                                      | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/xpraWithNvenc.x86_64-linux/all         |
