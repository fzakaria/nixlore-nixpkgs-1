From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-metrics: init at 0.2.6
Date: Mon, 02 Jun 2025 06:48:26 +0000
Message-ID: <412961.rc2120213511@nixpkgs.nixlore.dev>
In-Reply-To: <412961.rc2119248441@nixpkgs.nixlore.dev>
References: <412961@nixpkgs.nixlore.dev> <412961.rc2119248441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412961#discussion_r2120213511
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-metrics/package.nix b/pkgs/by-name/gi/git-metrics/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pkg-config
> +    gitMinimal
> +  ];
> +
> +  checkFlags = [
> +    # requires git author information to be detectable

```
line 269: writableTmpDirAsHomeHook: command not found
```

Please provide a patch. I do not care enough for the tests.
