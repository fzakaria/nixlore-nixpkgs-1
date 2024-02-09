From: "alezkv" <alezkv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sheldon: 0.7.3 -> 0.7.4
Date: Fri, 09 Feb 2024 13:59:34 +0000
Message-ID: <287249.rc1484356554@nixpkgs.nixlore.dev>
In-Reply-To: <287249.rc1483592350@nixpkgs.nixlore.dev>
References: <287249@nixpkgs.nixlore.dev> <287249.rc1483592350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287249#discussion_r1484356554
X-GitHub-Login: alezkv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
> @@ -11,16 +11,16 @@
> [...]
> +  version = "0.7.4";
>  
>    src = fetchFromGitHub {
>      owner = "rossmacarthur";
>      repo = pname;
> -    rev = version;
> -    hash = "sha256-vGFR8NL3bOCUuNr0KQuAbjQMxvFbN/T9aVmf7Wxt9JU=";
> +    rev = "9a56dcfc79c6e9f9bcf8480c162c50db013bb172";

@sikmir @seqizz I thought that having "more stable" variable like a hash here is better. Do I miss smt here?
