From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sat, 31 Aug 2024 19:33:23 +0000
Message-ID: <337953.rc1739910007@nixpkgs.nixlore.dev>
In-Reply-To: <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1739910007
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "zulip-emoji-mapping";
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "GearKite";
> +    repo = "zulip-emoji-mapping";
> +    rev = "973afff3466b8423298c3e671bf3011e0815626b";

```suggestion
    rev = "v${version}";
```
