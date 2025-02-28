From: "levigross" <levigross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at v1.10.0
Date: Fri, 28 Feb 2025 03:39:30 +0000
Message-ID: <385461.rc1974712307@nixpkgs.nixlore.dev>
In-Reply-To: <385461.rc1974514109@nixpkgs.nixlore.dev>
References: <385461@nixpkgs.nixlore.dev> <385461.rc1974514109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385461#discussion_r1974712307
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  dependencies = [
> +    protobuf
> +    types-protobuf
> +    typing-extensions
> +  ];
> +  pythonImportsCheck = [ "temporalio" ];
> +

This causes the tests to fail (because the binary artifact is a part of the test). Can I skip it?
