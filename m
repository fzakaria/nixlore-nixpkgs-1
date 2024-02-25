From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious-router: init at 1.1
Date: Sun, 25 Feb 2024 17:29:21 +0000
Message-ID: <291384.rc1501863770@nixpkgs.nixlore.dev>
In-Reply-To: <291384.patch.488c293cbdc1@nixpkgs.nixlore.dev>
References: <291384@nixpkgs.nixlore.dev> <291384.patch.488c293cbdc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291384#discussion_r1501863770
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "invidious-router";
> +  version = "1.0";
> +in buildGo122Module {
> +  inherit pname version;
> +
> +  src = fetchFromGitLab {
> +    owner = "gaincoder";
> +    repo = pname;

```suggestion
    repo = "invidious-router";
```

https://github.com/NixOS/nixpkgs/issues/277994
