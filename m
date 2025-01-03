From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.frigidaire: Init at 0.1.1
Date: Fri, 03 Jan 2025 14:11:42 +0000
Message-ID: <370486.rc1901821015@nixpkgs.nixlore.dev>
In-Reply-To: <370486.patch.9de54116901b@nixpkgs.nixlore.dev>
References: <370486@nixpkgs.nixlore.dev> <370486.patch.9de54116901b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370486#discussion_r1901821015
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  owner = "bm1549";
> +  domain = "frigidaire";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "home-assistant-frigidaire";
> +    rev = version;

```suggestion
    tag = version;
```
