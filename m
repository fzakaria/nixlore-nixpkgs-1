From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xee: init at 0.1.5
Date: Thu, 03 Apr 2025 12:48:17 +0000
Message-ID: <394358.rc2026927585@nixpkgs.nixlore.dev>
In-Reply-To: <394358.rc2026849766@nixpkgs.nixlore.dev>
References: <394358@nixpkgs.nixlore.dev> <394358.rc2026849766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394358#discussion_r2026927585
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xee/package.nix b/pkgs/by-name/xe/xee/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      elif sys.argv == ["git", "status", "-s"]:
> +          pass
> +      elif sys.argv == ["git", "log", "-1", "--pretty=%ct"]:
> +          print(os.environ.get("SOURCE_DATE_EPOCH", "0"))
> +      else:
> +          raise RuntimeError(sys.argv[1:])
> +    '')
> +  ];

Yep, I think that'd be good.
Feel free to open a PR for that and CC me! :tada:
