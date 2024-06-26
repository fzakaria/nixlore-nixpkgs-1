From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Wed, 26 Jun 2024 00:36:14 +0000
Message-ID: <316975.c2190294492@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2190294492
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
at /nix/store/cv4xysa8n4mh9cij9vsw8r1ydqrj7r9x-nixos/modules/services/video/wivrn.nix:67:29:
       >
       >            66|             ];
       >            67|             application = [ pkgs.wlx-overlay-s ];
       >              |                             ^
       >            68|             tcp_only = true;
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
```
It has something to do with `pkgs.wlx-overlay-s` in the example for the json config. I don't exactly know what that means, are packages not supposed to be used in there or something? Maybe because its evaluated to a path?
