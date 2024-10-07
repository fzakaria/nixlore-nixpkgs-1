From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph* 20241006 update
Date: Mon, 07 Oct 2024 04:46:37 +0000
Message-ID: <346948.rc1789480983@nixpkgs.nixlore.dev>
In-Reply-To: <346948.rc1789464666@nixpkgs.nixlore.dev>
References: <346948@nixpkgs.nixlore.dev> <346948.rc1789464666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346948#discussion_r1789480983
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint/default.nix b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
> @@ -31,11 +33,16 @@ buildPythonPackage rec {
>  
>    dependencies = [ langchain-core ];
>  
> +  propagatedBuildInputs = [ msgpack ];
> +
> +  pythonRelaxDeps = [ "msgpack" ]; # Can drop after 1.1.0 release

Should I comment around bedtime? Clearly not. In any case, I clarified the comment text. 

Thanks for catching it.
