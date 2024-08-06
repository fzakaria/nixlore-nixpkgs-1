From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Tue, 06 Aug 2024 17:06:08 +0000
Message-ID: <286496.rc1705865214@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.182598702309@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.182598702309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1705865214
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdiff/default.nix b/pkgs/development/python-modules/pdiff/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  dependencies = [ colorama ];
> +
> +  pythonImportsCheck = [ "pdiff" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {

Please iterate all of these issues with `with lib;`.
