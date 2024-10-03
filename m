From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:42:38 +0000
Message-ID: <346043.rc1786914543@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.75bc428cf242@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.75bc428cf242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786914543
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  };
> +
> +  linenoise = fetchFromGitHub {
> +    owner = "antirez";
> +    repo = "linenoise";
> +    rev = "c894b9e59f02203dbe4e2be657572cf88c4230c3";
> +    sha256 = "sha256-nKxwWuSqr89lvI9Y3QAW5Mo7/iFfMNj/OOQVeA/FWnE=";
> +  };

No idea. I assumed there was a reason for using these specific versions. If someone wants to do that in another PR, that’s fine. I don’t want to spend time breaking things unnecessarily given that the next staging-next cycle is coming soon.
