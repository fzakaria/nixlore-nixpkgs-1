From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daisyUI: Init at 4.9.0
Date: Thu, 31 Oct 2024 09:51:35 +0000
Message-ID: <300231.rc1824172807@nixpkgs.nixlore.dev>
In-Reply-To: <300231.patch.dc763d353cdf@nixpkgs.nixlore.dev>
References: <300231@nixpkgs.nixlore.dev> <300231.patch.dc763d353cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300231#discussion_r1824172807
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daisyui/package.nix b/pkgs/by-name/da/daisyui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "A free and open-source Tailwind CSS component library";
> +    homepage = "https://daisyui.com/";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.osmano807 ];

```suggestion
  meta = {
    description = "A free and open-source Tailwind CSS component library";
    homepage = "https://daisyui.com/";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.osmano807 ];
```
