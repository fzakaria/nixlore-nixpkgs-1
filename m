From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Thu, 01 May 2025 12:55:16 +0000
Message-ID: <371527.c2844799082@nixpkgs.nixlore.dev>
In-Reply-To: <371527@nixpkgs.nixlore.dev>
References: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527#issuecomment-2844799082
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--gpus all` fails

That's the runtime wrapper though? Might be related to a recent PR that split the outputs further
