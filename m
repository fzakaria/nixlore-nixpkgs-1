From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 20 Apr 2025 22:19:06 +0000
Message-ID: <393359.c2817364861@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2817364861
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ollama`, the local LLM runner, is updated from 0.3.12 (`release-24.11`) to 0.5.7 (`master`).

However, the upstream introduces a breaking change  in 0.5.5 (ollama/ollama#7935), causing `ollama create my-model -f path/to/my-modelfile.txt` to fail when `my-modefile.txt` uses the previously-supported Dockerfile-like format instead of JSON. (ollama/ollama-js#194, while the same error message is encountered when invoking the command line). Such update hits Nixpkgs at #373234.

Should we add a release note for this, or perhaps `ollama_0_5_4`?

@abysssol @dit7ya @elohmeier @prusnak @RoyDubnium
