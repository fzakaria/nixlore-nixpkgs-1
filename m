From: "svdarren" <svdarren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Wed, 15 May 2024 03:08:01 +0000
Message-ID: <311161.c2111496908@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2111496908
X-GitHub-Login: svdarren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think FastAPI CLI was introduced in [fastapi 0.111.0](https://github.com/tiangolo/fastapi/releases/tag/0.111.0), but currently nixpkgs has [fastapi 0.110.2](https://github.com/NixOS/nixpkgs/blob/068c0e3c956eb0738beb212b6331a59c4fec7df5/pkgs/development/python-modules/fastapi/default.nix#L41)

Good catch!  I just started testing FastAPI within the last few weeks so I didn't realize the CLI was so new.
