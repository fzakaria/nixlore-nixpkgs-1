From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:25:56 +0000
Message-ID: <272954.rc1425076985@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425076985
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -50,22 +50,20 @@ let
> [...]
> +    version = "unstable-2023-12-01";
>      src = fetchFromGitHub {
>        owner = "tmux-plugins";
>        repo = "tmux-battery";
> -      rev = "f8b8e8451990365e0c98c38c184962e4f83b793b";
> -      sha256 = "1bhdzsx3kdjqjmm1q4j8937lrpkzf71irr3fqhdbddsghwrrmwim";
> +      rev = "48fae59ba4503cf345d25e4e66d79685aa3ceb75";
> +      sha256 = "1gx5f6qylzcqn6y3i1l92j277rqjrin7kn86njvn174d32wi78y8";

Would you mind updating to SRI hashes since you're updating the hashes anyway?

```suggestion
      hash = "sha256-asdfasdfasdfasdfasdf....";
```
