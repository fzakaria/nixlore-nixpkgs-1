From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Tue, 03 Sep 2024 18:55:24 +0000
Message-ID: <335603.c2327205635@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#issuecomment-2327205635
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

easiest way imo would be to fix the script and then rerun it before this PR to identify the differences. one problem is the missing `\b` at the end and missing `\W` at the beginning which ends up matching substrings.
