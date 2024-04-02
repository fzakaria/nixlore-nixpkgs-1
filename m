From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] substitute{,All,AllFiles}: move to `pkgs/by-name`.
Date: Tue, 02 Apr 2024 17:21:06 +0000
Message-ID: <301002.c2032621995@nixpkgs.nixlore.dev>
In-Reply-To: <301002@nixpkgs.nixlore.dev>
References: <301002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301002#issuecomment-2032621995
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pkgs.substitute: This attribute defined by pkgs/by-name/su/substitute/package.nix is not a derivation
pkgs.substituteAll: This attribute defined by pkgs/by-name/su/substituteAll/package.nix is not a derivation
pkgs.substituteAllFiles: This attribute defined by pkgs/by-name/su/substituteAllFiles/package.nix is not a derivation
```

You know, I thought that this was allowed, but I was the one who CRed these changes!
