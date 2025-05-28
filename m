From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Wed, 28 May 2025 17:34:01 +0000
Message-ID: <407981.rc2112423024@nixpkgs.nixlore.dev>
In-Reply-To: <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2112423024
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,137 @@
> [...]
> +{
> +  options = {
> +    services.filebrowser = {
> +      enable = lib.mkEnableOption "FileBrowser";
> +
> +      package = lib.mkPackageOption pkgs "filebrowser" { };
> +
> +      openFirewall = lib.mkEnableOption "open firewall ports for FileBrowser";

```suggestion
      openFirewall = lib.mkEnableOption "opening firewall ports for FileBrowser";
```

Otherwise it'll look like this

![image](https://github.com/user-attachments/assets/9580d39a-571b-488c-92d1-470854ce198c)

Or you could override the description.
