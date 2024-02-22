From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Thu, 22 Feb 2024 20:52:26 +0000
Message-ID: <287077.c1960294200@nixpkgs.nixlore.dev>
In-Reply-To: <287077@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#issuecomment-1960294200
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a regression introduced in https://github.com/NixOS/nixpkgs/pull/290266
# Failure
```
 nix build 'github:nixos/nixpkgs/b5ec6b57951f45054a0f014e99a52d0e0fefffc8#pkgs.pkgsCross.mingw32.icu'
```

# Success
```
nix build 'github:nixos/nixpkgs/c55877fec80f586f8205c98ae3024bcc05e04689#pkgs.pkgsCross.mingw32.icu'
```

```
git log --grep='icu'
```

@afh @7c6f434c @kirillrdy
