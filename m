From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: 0.14.2-Beta -> 0.15.2-Beta
Date: Thu, 24 Oct 2024 13:57:45 +0000
Message-ID: <349798.rc1815046432@nixpkgs.nixlore.dev>
In-Reply-To: <349798.rc1807444168@nixpkgs.nixlore.dev>
References: <349798@nixpkgs.nixlore.dev> <349798.rc1807444168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349798#discussion_r1815046432
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix

> the hash isn't correctly checked as i've used `hash` instead of `sha256`

That's odd. From what I can tell, `hash` seems to be preferred nowadays, as the SRI hash (`sha256-...`) includes the type already.
