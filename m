From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn-webview: init at 1.2.0
Date: Sun, 28 Jul 2024 23:31:52 +0000
Message-ID: <302409.rc1694359018@nixpkgs.nixlore.dev>
In-Reply-To: <302409.patch.a45a079bbc27@nixpkgs.nixlore.dev>
References: <302409@nixpkgs.nixlore.dev> <302409.patch.a45a079bbc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302409#discussion_r1694359018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview/package.nix b/pkgs/by-name/op/openfortivpn-webview/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  version = "1.2.0";
> +in
> +
> +buildNpmPackage {
> +  inherit version;
> +
> +  pname = "openfortivpn-webview";

```suggestion
in
buildNpmPackage {
  pname = "openfortivpn-webview";
  inherit version;
```
