From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 20230918 -> 20231117
Date: Sat, 18 Nov 2023 10:28:32 +0000
Message-ID: <268177.c1817470361@nixpkgs.nixlore.dev>
In-Reply-To: <268177@nixpkgs.nixlore.dev>
References: <268177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268177#issuecomment-1817470361
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the entire postPatch can be removed.
Tiktoken as been unpinned in [v20231105](https://github.com/openai/whisper/blob/main/CHANGELOG.md#v20231105)
Openai-triton is always propagated and can also be removed from the package: https://github.com/NixOS/nixpkgs/blob/c757e9bd77b16ca2e03c89bf8bc9ecb28e0c06ad/pkgs/development/python-modules/torch/default.nix#L380-L381
