From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Tue, 01 Jul 2025 14:27:15 +0000
Message-ID: <420437.rc2177756071@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.116c9317c0fa@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.116c9317c0fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2177756071
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wacz/default.nix b/pkgs/development/python-modules/wacz/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    # signing = [
> +    #   authsign # not packaged
> +    # ];
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    jsonlines # Not even actually used...

What do you mean here exactly? Does upstream use `import jsonlines` but they could in principal delete this `import`?
