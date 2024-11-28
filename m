From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:02:31 +0000
Message-ID: <341095.rc1862716997@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.4c96e9ae8f6b@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.4c96e9ae8f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862716997
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamctl/package.nix b/pkgs/by-name/st/steamctl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "steamctl";
> +  version = "0.9.5";
> +  pyproject = true;

```suggestion
  pyproject = false;
```
