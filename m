From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon-rs: 0.6.1 -> 0.6.2
Date: Mon, 08 Apr 2024 09:18:44 +0000
Message-ID: <302514.rc1555500535@nixpkgs.nixlore.dev>
In-Reply-To: <302514.patch.69a76a7dd5f1@nixpkgs.nixlore.dev>
References: <302514@nixpkgs.nixlore.dev> <302514.patch.69a76a7dd5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302514#discussion_r1555500535
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon-rs/default.nix b/pkgs/applications/virtualization/conmon-rs/default.nix
> @@ -7,19 +7,19 @@
> [...]
> +  version = "0.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "containers";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-B8uloch+ucOLIIR64GE5Z8ahe2NLqPmDGcugQVSqpl4=";
> +    sha256 = "sha256-+htd9RJGSFzzyEQSBJGIzurQDQgpJ+sJHLPe3aPH0cg=";

```suggestion
    hash = "sha256-+htd9RJGSFzzyEQSBJGIzurQDQgpJ+sJHLPe3aPH0cg=";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
