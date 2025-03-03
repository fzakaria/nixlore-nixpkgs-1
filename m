From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Mon, 03 Mar 2025 23:15:28 +0000
Message-ID: <338281.rc1978371924@nixpkgs.nixlore.dev>
In-Reply-To: <338281.rc1852681281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.rc1852681281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1978371924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +buildGoModule rec {
> +  pname = "nesting";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "gitlab-org/fleeting";

```suggestion
    owner = "gitlab-org";
    group = "fleeting";
```
