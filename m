From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwertone: init at 0.5.0
Date: Tue, 11 Mar 2025 14:59:53 +0000
Message-ID: <388974.rc1989490443@nixpkgs.nixlore.dev>
In-Reply-To: <388974.patch.d3e7821e8f59@nixpkgs.nixlore.dev>
References: <388974@nixpkgs.nixlore.dev> <388974.patch.d3e7821e8f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388974#discussion_r1989490443
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwertone/package.nix b/pkgs/by-name/qw/qwertone/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [
> +    alsa-lib
> +    atk
> +    gtk3
> +  ];
> +
> +  meta = {
> +    description = "Music synthesizer";

```suggestion
    description = "Simple music synthesizer app based on usual qwerty-keyboard for input";
```
