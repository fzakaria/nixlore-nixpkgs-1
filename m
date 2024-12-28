From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodegen: init at 2.42.0
Date: Sat, 28 Dec 2024 19:04:57 +0000
Message-ID: <367199.c2564405586@nixpkgs.nixlore.dev>
In-Reply-To: <367199@nixpkgs.nixlore.dev>
References: <367199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367199#issuecomment-2564405586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made the changes you suggested, but I have a question about `passthru.updateScript`. I was under the impression that the default was to use `nix-update-script`. Are you just suggesting that I be explicit here or am I wrong about the default behavior?

No, AFAIK there is no default (in general: all packages under `pythonPackages` have `nix-update-script` by default). So it is useful to explicitly add it.
