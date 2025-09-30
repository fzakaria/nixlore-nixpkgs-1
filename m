From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: fix cross
Date: Tue, 30 Sep 2025 07:50:29 +0000
Message-ID: <407238.rc2390205282@nixpkgs.nixlore.dev>
In-Reply-To: <407238.patch.c1c39904a2d6@nixpkgs.nixlore.dev>
References: <407238@nixpkgs.nixlore.dev> <407238.patch.c1c39904a2d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407238#discussion_r2390205282
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/micropython/package.nix b/pkgs/by-name/mi/micropython/package.nix
> @@ -44,6 +45,31 @@ stdenv.mkDerivation rec {
>        hash = "sha256-Sllp/iWWEhykMJ3HALw5KzR4ta22120Jcl51JZCkZE0=";
>      })
>    ];

```suggestion
```
Otherwise it doesn't parse. (Sorry for the late review, I was rather busy the last few months..)
