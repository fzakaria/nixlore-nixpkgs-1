From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.4.1 -> 2.5.0
Date: Wed, 20 Aug 2025 17:57:25 +0000
Message-ID: <421920.rc2288904916@nixpkgs.nixlore.dev>
In-Reply-To: <421920.rc2288568560@nixpkgs.nixlore.dev>
References: <421920@nixpkgs.nixlore.dev> <421920.rc2288568560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421920#discussion_r2288904916
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -8,6 +8,7 @@
>    fuse3,
>    lzip,
>    patch,
> +  protobuf_27,

@kragniz I went with your approach, and now pushed. Can you test, and see if the Protobuf runtime warnings still appear?

It's taken a while to get this PR reviewed and merged, but I think it's worth getting v2.5.0 in the pipeline, then awaiting v2.6.0. I have no info on the release date of v2.6.0.
