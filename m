From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 11:19:26 +0000
Message-ID: <314440.rc1656956803@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1656956803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Radicle httpd";
> +    longDescription = ''
> +      A Radicle HTTP daemon exposing a JSON HTTP API that allows someone to browse local
> +      repositories on a Radicle node via their web browser.
> +    '';

```suggestion
    description = "Radicle HTTP daemon exposing a JSON HTTP API";
    longDescription = ''
      A Radicle HTTP daemon exposing a JSON HTTP API that allows someone to browse local
      repositories on a Radicle node via their web browser.
    '';
```
