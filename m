From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.accelerate: fix/skip failing darwin tests
Date: Sat, 11 May 2024 13:38:19 +0000
Message-ID: <310829.c2105750961@nixpkgs.nixlore.dev>
In-Reply-To: <310829@nixpkgs.nixlore.dev>
References: <310829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310829#issuecomment-2105750961
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310829` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- libretranslate
- libretranslate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist

  34 packages built:

- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.diffusers
- python311Packages.diffusers.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.stanza
- python312Packages.stanza.dist
