From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.beniget: 0.4.1 -> 0.4.2.post1
Date: Tue, 13 Aug 2024 14:49:56 +0000
Message-ID: <333208.rc1715435623@nixpkgs.nixlore.dev>
In-Reply-To: <333208.patch.7828a0d8ac3b@nixpkgs.nixlore.dev>
References: <333208@nixpkgs.nixlore.dev> <333208.patch.7828a0d8ac3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333208#discussion_r1715435623
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beniget/default.nix b/pkgs/development/python-modules/beniget/default.nix
> @@ -1,25 +1,36 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
>    meta = {
>      description = "Extract semantic information about static Python code";
>      homepage = "https://github.com/serge-sans-paille/beniget";
>      license = lib.licenses.bsd3;
> +    maintainers = [ ];

Maybe you'd like to add yourself? :)
