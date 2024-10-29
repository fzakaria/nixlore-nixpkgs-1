From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno-chainsaw: 0.2.8 -> 0.2.11
Date: Tue, 29 Oct 2024 21:39:32 +0000
Message-ID: <352203.rc1821564021@nixpkgs.nixlore.dev>
In-Reply-To: <352203.patch.a8e0baa36e32@nixpkgs.nixlore.dev>
References: <352203@nixpkgs.nixlore.dev> <352203.patch.a8e0baa36e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352203#discussion_r1821564021
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -11,23 +11,23 @@
> [...]
> -    hash = "sha256-elszVinOGL4IbMNK3RTtzJPRRqs7qgqITQqj0g/wyk8=";
> +    hash = "sha256-s66TG4r3WSmEfcJzibu8uKv1Pr0aKfTEFNfJzLHjbIA=";
>    };
>  
> -  vendorHash = "sha256-HDmnI+WVv4cUia+IXrBdFBFnrxKMSFjKD6LUZ393sqs=";
> +  vendorHash = "sha256-NQJbj1lFR5947Lrw5nSsdfYlkWjTWJ5ybMq7Bpd/s3I=";
> +
> +  subPackages = [ "." ];

Otherwise it complains about "missing" hack/controller-gen :shrug:
