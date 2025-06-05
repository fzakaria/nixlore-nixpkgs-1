From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Thu, 05 Jun 2025 22:04:14 +0000
Message-ID: <414346.rc2130599167@nixpkgs.nixlore.dev>
In-Reply-To: <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2130599167
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikiman/update.nu b/pkgs/by-name/wi/wikiman/update.nu

Wow, this update script has zero dependencies except for the interpreter it runs in! You've inspired me to also start writing update scripts in nushell. 😅
