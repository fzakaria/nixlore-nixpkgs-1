From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.groq: init at 0.11.0
Date: Tue, 17 Sep 2024 01:57:51 +0000
Message-ID: <341587.rc1762172122@nixpkgs.nixlore.dev>
In-Reply-To: <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
References: <341587@nixpkgs.nixlore.dev> <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341587#discussion_r1762172122
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pytestFlagsArray = [
> +    "--ignore=tests/api_resources"
> +    "--ignore=tests/test_client.py"
> +  ];
> +
> +  disabledTests = [
> +    "test_response"

Could you leave a comment on why we disabled them?
