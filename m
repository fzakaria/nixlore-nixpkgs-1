From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Thu, 13 Mar 2025 13:50:56 +0000
Message-ID: <389259.rc1993572262@nixpkgs.nixlore.dev>
In-Reply-To: <389259.rc1992906986@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.rc1992906986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r1993572262
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -16,18 +16,24 @@
> [...]
>      repo = "StreamController";
>      owner = "StreamController";
>      inherit rev;
> -    hash = "sha256-tgbqURtqp1KbzOfXo4b4Dp3N8Sg8xcUSTwdEFXq+f6w=";
> +    hash = "sha256-pE92/oX9iZYCIhwDkPkjPq/cDUQLUGs+Ou5rjFEIBpo=";
>    };
>  
> +  # Some plugins needs to load things dynamically and in that case we won't find python3 without this

`python3` might be good to add, but currently it's not too bad. I've made a local patch for `kdotool` as well but that's only needed for KDE so not sure how to handle that.
