From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add support for Yoto custom component
Date: Tue, 31 Dec 2024 14:37:41 +0000
Message-ID: <368833.rc1900142390@nixpkgs.nixlore.dev>
In-Reply-To: <368833.patch.eb75913a1a6c@nixpkgs.nixlore.dev>
References: <368833@nixpkgs.nixlore.dev> <368833.patch.eb75913a1a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368833#discussion_r1900142390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix b/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cdnninja";
> +    repo = "yoto_ha";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-uaakUxuPxYqLnE2UK6ept91Lycvvhr0r9vZw44y1W4g=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
