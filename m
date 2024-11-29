From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parca-agent: init at 0.35.0
Date: Fri, 29 Nov 2024 14:39:19 +0000
Message-ID: <360132.rc1863615256@nixpkgs.nixlore.dev>
In-Reply-To: <360132.patch.a23730505eb0@nixpkgs.nixlore.dev>
References: <360132@nixpkgs.nixlore.dev> <360132.patch.a23730505eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360132#discussion_r1863615256
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parca-agent/package.nix b/pkgs/by-name/pa/parca-agent/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildGoModule rec {
> +  pname = "parca-agent";
> +  version = "0.35.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "parca-dev";
> +    repo = "parca-agent";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
