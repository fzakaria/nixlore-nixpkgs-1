From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Fri, 26 Jan 2024 03:54:21 +0000
Message-ID: <265056.rc1467200319@nixpkgs.nixlore.dev>
In-Reply-To: <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1467200319
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Execute commands from mouse events such as clicks/wheel on the side/corners of the screen, or drawing shapes";
> +    homepage = "https://github.com/jersou/mouse-actions";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rgri ];
> +    mainProgram = "mouse-actions";
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = platforms.linux;
```
