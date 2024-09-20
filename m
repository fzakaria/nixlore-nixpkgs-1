From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-meta: 0.3.2 -> 0.4.0
Date: Fri, 20 Sep 2024 10:40:56 +0000
Message-ID: <342988.c2363417714@nixpkgs.nixlore.dev>
In-Reply-To: <342988@nixpkgs.nixlore.dev>
References: <342988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342988#issuecomment-2363417714
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but ofborg hasn't built it yet

It's not going to build them because of olm being marked as insecure, I think.

```
       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘olm-3.2.16’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "olm-3.2.16"
              ];
            }
```

EDIT: I.e. see the other runs https://github.com/NixOS/nixpkgs/pull/342988/checks?check_run_id=30375767936 :)
