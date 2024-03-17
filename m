From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Sun, 17 Mar 2024 22:26:34 +0000
Message-ID: <296697.rc1527628190@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.86235525c0b4@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.86235525c0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1527628190
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sharkey.md b/nixos/modules/services/networking/sharkey.md
> @@ -0,0 +1,64 @@
> [...]
> +    };
> +  };
> +  services.postgresql = {
> +    enable = true;
> +    ensureDatabases = [ "sharkey" ];
> +    ensureUsers = [
> +      {
> +        name = "sharkey;

Missing closing quotation mark
```diff
-        name = "sharkey;
+        name = "sharkey”;
```
