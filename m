From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.3.22 -> 1.4.1
Date: Mon, 25 Dec 2023 10:46:02 +0000
Message-ID: <273932.c1868922857@nixpkgs.nixlore.dev>
In-Reply-To: <273932@nixpkgs.nixlore.dev>
References: <273932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273932#issuecomment-1868922857
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> +  patches = [
> +    # remove when IsmaelMartinez/teams-for-linux#1058 is merged
> +    (fetchpatch {
> +      name = "teams-for-linux-fix-version.patch";
> +      url = "https://github.com/IsmaelMartinez/teams-for-linux/commit/1d14947eef35c6a2e0cbdfcce405820f8dd36c68.diff";
> +      hash = "sha256-kj2jEAqgZ0frUw85hY23mFYFcXz95z/WQSDymsheDfg=";
> +    })
> +  ];
> +
> ```

Applied, thanks!
