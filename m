From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesnarfer: init at 0.1
Date: Sat, 03 Aug 2024 01:12:55 +0000
Message-ID: <325626.rc1702425151@nixpkgs.nixlore.dev>
In-Reply-To: <325626.patch.9dbce0c3b66c@nixpkgs.nixlore.dev>
References: <325626@nixpkgs.nixlore.dev> <325626.patch.9dbce0c3b66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325626#discussion_r1702425151
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesnarfer/package.nix b/pkgs/by-name/bl/bluesnarfer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bluesnarfer $out/bin/bluesnarfer
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A bluetooth bluesnarfing Utility";

```suggestion
    description = "bluetooth bluesnarfing utility";
```
