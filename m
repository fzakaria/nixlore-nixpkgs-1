From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: python3.12-torch is marked as broken, refusing to evaluate.
Date: Mon, 03 Mar 2025 18:36:01 +0000
Message-ID: <379354.c2695238707@nixpkgs.nixlore.dev>
In-Reply-To: <379354@nixpkgs.nixlore.dev>
References: <379354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379354#issuecomment-2695238707
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that those which build with rocm support by default will be. Those which require rocmSupport = true won't and it's always a pain in my ass.

The packages under `rocmPackages` should evaluate exactly the same regardless of the rocmSupport config value and not need rebuilt, so hopefully it's not too bad once those are cached.
