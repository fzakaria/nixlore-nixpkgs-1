From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.encodec: replace torch*-bin with torch*
Date: Wed, 11 Dec 2024 20:44:58 +0000
Message-ID: <364079.c2537110412@nixpkgs.nixlore.dev>
In-Reply-To: <364079@nixpkgs.nixlore.dev>
References: <364079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364079#issuecomment-2537110412
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this seems to imply torchaudio is broken (unrelated to this PR) where cudaCapabilities are (likely) null.

Looks like the evaluation error comes from `tts`, which has been marked broken since April, but uses a Python with torch/torchvision/tensorflow overridden to be the `-bin` versions.
