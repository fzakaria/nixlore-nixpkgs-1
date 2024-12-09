From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Mon, 09 Dec 2024 21:47:26 +0000
Message-ID: <345554.rc1876808386@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1876808386
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unblob-native/default.nix b/pkgs/development/python-modules/unblob-native/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "unblob-native";
> +  version = "0.1.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "onekey-sec";
> +    repo = "unblob-native";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
