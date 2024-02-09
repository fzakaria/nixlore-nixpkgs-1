From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ugm: init at 1.4.0
Date: Fri, 09 Feb 2024 11:42:31 +0000
Message-ID: <287467.rc1484207976@nixpkgs.nixlore.dev>
In-Reply-To: <287467.patch.8794795cb905@nixpkgs.nixlore.dev>
References: <287467@nixpkgs.nixlore.dev> <287467.patch.8794795cb905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287467#discussion_r1484207976
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugm/package.nix b/pkgs/by-name/ug/ugm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "ugm";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ariasmn";
> +    repo = pname;

```suggestion
    repo = "ugm";
```
