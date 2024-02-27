From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Tue, 27 Feb 2024 23:55:07 +0000
Message-ID: <282377.c1967931026@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1967931026
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created #291946 to add assertions for the new breakage to get better error messages:
```
error:
Failed assertions:
- Using `environment.etc."pipewire<...>"` directly has been deprecated in 24.05. Use `services.pipewire.extraConfig` or `services.piepwire.configPackages` instead.
```
