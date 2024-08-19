From: "nuwawa" <nuwawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialgram: init at 5.4.1.1
Date: Mon, 19 Aug 2024 21:36:56 +0000
Message-ID: <321531.rc1722374965@nixpkgs.nixlore.dev>
In-Reply-To: <321531.patch.9e2357e0dfc4@nixpkgs.nixlore.dev>
References: <321531@nixpkgs.nixlore.dev> <321531.patch.9e2357e0dfc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321531#discussion_r1722374965
X-GitHub-Login: nuwawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  finalAttrs: previousAttrs: {
> +    pname = "materialgram";
> +    version = "5.2.1.1";
> +
> +    src = fetchFromGitHub {
> +      owner = "kukuruzka165";
> +      repo = "materialgram";
> +      rev = "v${finalAttrs.version}";

nitpick:
```suggestion
      rev = "refs/tags/v${finalAttrs.version}";
```
