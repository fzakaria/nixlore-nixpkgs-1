From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Wed, 15 Jan 2025 18:10:32 +0000
Message-ID: <373234.c2593629988@nixpkgs.nixlore.dev>
In-Reply-To: <373234@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#issuecomment-2593629988
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and can verify that now 0.5.5 runs well on x86_64 linux + Nvidia GPU. More specifically the `postInstall` addressed the issue that "since 0.5.2 without copying those libs, ollama will still work but does not start the model on CUDA".
