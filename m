From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 19:54:21 +0000
Message-ID: <315196.rc1621359722@nixpkgs.nixlore.dev>
In-Reply-To: <315196.patch.83a2e102fc2b@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev> <315196.patch.83a2e102fc2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#discussion_r1621359722
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "supergfxctl-plasmoid";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "jhyub";
> +    repo = pname;

```suggestion
    repo = "supergfxctl-plasmoid";
```

See https://github.com/NixOS/nixpkgs/issues/277994
