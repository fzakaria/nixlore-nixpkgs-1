From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: init
Date: Thu, 27 Mar 2025 09:35:37 +0000
Message-ID: <315400.rc2016069811@nixpkgs.nixlore.dev>
In-Reply-To: <315400.patch.b7ec5ffeca7d@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev> <315400.patch.b7ec5ffeca7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400#discussion_r2016069811
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-model/default.nix b/pkgs/development/python-modules/swh-model/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.softwareheritage.org";
> +    group = "swh";
> +    owner = "devel";
> +    repo = "swh-model";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
