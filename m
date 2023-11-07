From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: use python 3.10
Date: Tue, 07 Nov 2023 08:46:58 +0000
Message-ID: <263951.rc1384566455@nixpkgs.nixlore.dev>
In-Reply-To: <263951.rc1384281741@nixpkgs.nixlore.dev>
References: <263951@nixpkgs.nixlore.dev> <263951.rc1384281741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263951#discussion_r1384566455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -8,7 +8,7 @@
>  # buildInputs
>  , graphviz
>  , rizin
> -, python3
> +, python

Probably just for esthetics, but if there is a reason not to, we should leave it as python3.
