From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Remove long (18+ months) broken packages
Date: Fri, 17 May 2024 19:22:06 +0000
Message-ID: <310394.rc1605453481@nixpkgs.nixlore.dev>
In-Reply-To: <310394.rc1605318204@nixpkgs.nixlore.dev>
References: <310394@nixpkgs.nixlore.dev> <310394.rc1605318204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310394#discussion_r1605453481
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -538,6 +540,7 @@ mapAliases ({
>  
>    ### I ###
>  
> +  idrisPackages.sdl = throw "'name' has been removed, as it was broken and unmaintained"; # added 2024-05-09

oh you're right, hum i am not sure this is an oversight. I am not sure how to set it then, any idea?
