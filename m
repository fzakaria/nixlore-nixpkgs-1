From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.34.1 -> 2.34.2
Date: Fri, 11 Dec 2026 18:21:16 +0000
Message-ID: <599572.c7630435017@nixpkgs.nixlore.dev>
In-Reply-To: <599572@nixpkgs.nixlore.dev>
References: <599572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599572#issuecomment-7630435017
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599572`
Commit: `b979ddc1285a87008b06f465503e29886296545e`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.mmengine
- python313Packages.mmcv

  ✅ 85 packages built:

- humanbound
- dvc
- dvc-with-remotes
- gnome-frog
- froide
- froide-govplan
- aider-chat-with-playwright
- lasuite-drive
- aider-chat-with-bedrock
- aider-chat
- python313Packages.aioaquarite
- inventree
- lasuite-meet
- lasuite-docs
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-full
- python313Packages.celery
- python313Packages.celery-singleton
- python313Packages.celery-batches
- python313Packages.django-raster
- python313Packages.django-celery-email
- adscan
- python313Packages.djmail
- python313Packages.django-google-analytics-app
- python313Packages.dvc-task
- pretalx
- python313Packages.django-celery-beat
- python313Packages.django-structlog
- python313Packages.google-cloud-firestore
- python313Packages.firebase-admin
- mediagoblin
- python313Packages.flower
- python313Packages.celery-redbeat
- python313Packages.django-lasuite
- python313Packages.django-celery-results
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.dvc
- python313Packages.dvclive
- python313Packages.tenant-schemas-celery
- python314Packages.aioaquarite
- python313Packages.django-filingcabinet
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.celery-batches
- python314Packages.django-celery-email
- python314Packages.django-celery-beat
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.django-celery-results
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.celery
- python314Packages.dvc
- python314Packages.dvc-task
- python314Packages.dvc-hdfs
- python313Packages.dvc-hdfs
- python314Packages.flower
- python314Packages.google-cloud-firestore
- python314Packages.firebase-admin
- python314Packages.django-raster
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.dvclive
- paperless-ngx
- python314Packages.tenant-schemas-celery
- python313Packages.swh-scheduler
- tftui
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.swh-scheduler
- swh
- python313Packages.posthog
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python313Packages.jupysql
- vectorcode
- pretix
- vimPlugins.vectorcode-nvim
- tests.home-assistant-components.vistapool
- weblate

---

python313Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/tmpmy8vhw43...
= 1 failed, 767 passed, 121 skipped, 118 deselected, 331 warnings in 176.33s (0:02:56) =</pre>
