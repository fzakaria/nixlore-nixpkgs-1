From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Wed, 29 Jan 2025 00:11:34 +0000
Message-ID: <376133.rc1933030591@nixpkgs.nixlore.dev>
In-Reply-To: <376133.rc1927054997@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev> <376133.rc1927054997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#discussion_r1933030591
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9648,6 +9648,10 @@ self: super: with self; {
>  
>    onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
>  
> +  onnxsim = callPackage ../development/python-modules/onnxsim { };
> +
> +  onnx-simplifier = callPackage ../development/python-modules/onnxsim { };

Is there precedence for having these kinds of aliases (i.e. to reflect aliases in PyPI) in nixpkgs? My feeling is that it's kind of annoying/confusing when these kinds of packages exist in PyPI, so unless there's a reason it's necessary it should be avoided in nixpkgs.
