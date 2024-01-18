From: "yisraeldov" <yisraeldov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-ls: init at 0.1.0
Date: Thu, 18 Jan 2024 00:58:06 +0000
Message-ID: <281653.rc1456688273@nixpkgs.nixlore.dev>
In-Reply-To: <281653.rc1456674066@nixpkgs.nixlore.dev>
References: <281653@nixpkgs.nixlore.dev> <281653.rc1456674066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281653#discussion_r1456688273
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fennel-ls/default.nix b/pkgs/development/tools/language-servers/fennel-ls/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "fennel-ls";
> +  version = "0.1.0";
> +
> +  src = fetchgit {
> +    url = "https://git.sr.ht/~xerool/fennel-ls/";
> +    rev = version;
> +    sha256 = "sha256-RW3WFJGwascD4YnnrAm/2LFnVigzgtfzVubLMDW9J5s=";
> +  };

Thanks for the suggestions, what is the difference here ?
