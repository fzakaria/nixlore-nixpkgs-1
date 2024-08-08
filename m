From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: use _experimental-update-script-combinators
Date: Thu, 08 Aug 2024 20:29:46 +0000
Message-ID: <333278.c2276601210@nixpkgs.nixlore.dev>
In-Reply-To: <333278@nixpkgs.nixlore.dev>
References: <333278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333278#issuecomment-2276601210
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just adding a comment with
> 
> ```nix
> # nixpkgs-update: no auto update
> ```
> 
> would to stop the bot from updating the packages, and there is no need to remove the update scripts, which also would help people with updating packages.

Should this comment be added on top of `passthru.updateScript` or could it be anywhere on the file?
