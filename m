From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmopolitan: 2.2 -> 4.0.2
Date: Sun, 20 Apr 2025 15:08:29 +0000
Message-ID: <400333.rc2051744477@nixpkgs.nixlore.dev>
In-Reply-To: <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
References: <400333@nixpkgs.nixlore.dev> <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400333#discussion_r2051744477
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
> @@ -11,13 +12,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

Would probably be better since we don't risk messing up cosmocc with our own cc.
