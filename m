From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-20241027 -> 2024-final
Date: Sun, 30 Mar 2025 00:53:07 +0000
Message-ID: <390498.rc2020039452@nixpkgs.nixlore.dev>
In-Reply-To: <390498.rc2018224475@nixpkgs.nixlore.dev>
References: <390498@nixpkgs.nixlore.dev> <390498.rc2018224475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390498#discussion_r2020039452
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -44,12 +44,12 @@ let
>    version = {
>      # day of the snapshot being taken
>      year = "2024";

> The texliveYear is defined below this, as a separate variable.

We should fix it then, it shouldn't show up anywhere for "final" mode.
