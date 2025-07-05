From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-screenpad-ctl: init at 1.0.0
Date: Sat, 05 Jul 2025 11:03:41 +0000
Message-ID: <416563.rc2187101932@nixpkgs.nixlore.dev>
In-Reply-To: <416563.patch.72b76af1f2be@nixpkgs.nixlore.dev>
References: <416563@nixpkgs.nixlore.dev> <416563.patch.72b76af1f2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416563#discussion_r2187101932
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix b/pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "Brightness control program for the asus-wmi-screenpad kernel module";
> +    mainProgram = "asus-wmi-screenpad-ctl";
> +    homepage = "https://github.com/aldenparker/asus-wmi-screenpad-ctl";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ aldenparker ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.linux;
```
