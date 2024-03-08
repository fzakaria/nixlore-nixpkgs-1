From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: 0-unstable-2024-02-24 -> 0-unstable-2024-02-26
Date: Fri, 08 Mar 2024 13:52:35 +0000
Message-ID: <294071.rc1517744003@nixpkgs.nixlore.dev>
In-Reply-To: <294071.patch.4fbedf82662e@nixpkgs.nixlore.dev>
References: <294071@nixpkgs.nixlore.dev> <294071.patch.4fbedf82662e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294071#discussion_r1517744003
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0-unstable-2024-02-26";
>  
>    src = fetchFromGitHub {
>      owner = "searxng";
>      repo = "searxng";
> -    rev = "d72fa99bd0a4d702a55188b07919ce5a764b1d6c";
> -    hash = "sha256-1A7dyWrF63fSSvWP+2HrCS6H8o/4CUlqiP0KANVZHUA=";
> +    rev = "22ffeb2702403e352ea4266f1b1c8b32a82e4564";

This is the PR commit from a fork, not the actual searxng repo. While this works, is there any reason why we should use this commit instead of anything from `master` after the PR was merged?
