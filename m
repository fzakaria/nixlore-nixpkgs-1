From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Thu, 20 Mar 2025 16:09:51 +0000
Message-ID: <370753.c2740983686@nixpkgs.nixlore.dev>
In-Reply-To: <370753@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#issuecomment-2740983686
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seahub still/again fails to build on current nixos-unstable with the same error:
```

       error: Package ‘python3.12-pysaml2-7.5.0’ in /nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source/pkgs/development/python-modules/pysaml2/default.nix:94 is marked as broken, refusing to evaluate.
```
