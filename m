From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.29.1 -> 1.29.2
Date: Sat, 24 Feb 2024 08:04:13 +0000
Message-ID: <290783.rc1501367136@nixpkgs.nixlore.dev>
In-Reply-To: <290783.rc1501202022@nixpkgs.nixlore.dev>
References: <290783@nixpkgs.nixlore.dev> <290783.rc1501202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290783#discussion_r1501367136
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/cri-o/default.nix b/pkgs/applications/virtualization/cri-o/default.nix
> @@ -15,13 +15,13 @@
> [...]
> +  version = "1.29.2";
>  
>    src = fetchFromGitHub {
>      owner = "cri-o";
>      repo = "cri-o";
>      rev = "v${version}";
> -    sha256 = "sha256-RL4JkEJMVduG06udIVlVdr+bj9wIGbun3rpeTCUehhk=";
> +    sha256 = "sha256-il28u2+Jv2gh6XqRV4y6u0FDZ4flmcp+bOj9aibL+ro=";

For my own understanding is `sha256` a legacy way, now superseeded by `hash`?

Thanks
