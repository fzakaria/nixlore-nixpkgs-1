From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-whisper: fix Darwin build
Date: Tue, 14 May 2024 17:16:19 +0000
Message-ID: <311503.rc1600393397@nixpkgs.nixlore.dev>
In-Reply-To: <311503.rc1600384552@nixpkgs.nixlore.dev>
References: <311503@nixpkgs.nixlore.dev> <311503.rc1600384552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311503#discussion_r1600393397
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -26,7 +27,6 @@
>  buildPythonPackage rec {
>    pname = "whisper";
>    version = "20231117";
> -  pyproject = true;

Done.
