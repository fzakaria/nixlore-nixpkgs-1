From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Stirling 0.33.1 -> 0.43.1 and minor improvments
Date: Mon, 24 Feb 2025 09:56:46 +0000
Message-ID: <380655.rc1967318693@nixpkgs.nixlore.dev>
In-Reply-To: <380655.rc1966411025@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev> <380655.rc1966411025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655#discussion_r1967318693
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -110,7 +130,13 @@ in
>          RestrictRealtime = true;
>          SystemCallArchitectures = "native";
>          SystemCallFilter = [

Indeed there is a slight difference. I think in this precise case those are equivalent but I do agree I should revert it.
