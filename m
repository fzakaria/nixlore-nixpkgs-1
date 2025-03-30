From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-20241027 -> 2024-final
Date: Sun, 30 Mar 2025 09:21:50 +0000
Message-ID: <390498.rc2020106886@nixpkgs.nixlore.dev>
In-Reply-To: <390498.rc2018224475@nixpkgs.nixlore.dev>
References: <390498@nixpkgs.nixlore.dev> <390498.rc2018224475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390498#discussion_r2020106886
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -44,12 +44,12 @@ let
>    version = {
>      # day of the snapshot being taken
>      year = "2024";

Not sure how that could be done? `texliveYear` is required for the first mirror URL below, and `year` for the last mirror URL. In fact that means the year really needs to be updated to 2025 (unless the last mirror URL doesn't work for the final release?)
