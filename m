From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leddy: Init at 0.1.0-unstable-2024-04-05
Date: Mon, 04 Nov 2024 18:35:15 +0000
Message-ID: <348613.rc1828207617@nixpkgs.nixlore.dev>
In-Reply-To: <348613.patch.8f8932152128@nixpkgs.nixlore.dev>
References: <348613@nixpkgs.nixlore.dev> <348613.patch.8f8932152128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348613#discussion_r1828207617
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leddy/package.nix b/pkgs/by-name/le/leddy/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [
> +    hidapi
> +    udev
> +  ];
> +  doCheck = false; # no tests
> +
> +  meta = {
> +    description = "LED controller for the Fnatic miniStreak and Fnatic Streak keyboards.";

```suggestion
    description = "LED controller for the Fnatic miniStreak and Fnatic Streak keyboards";
```
