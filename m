From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: update libudev dependency for built-in browser
Date: Fri, 25 Oct 2024 05:24:38 +0000
Message-ID: <350961.r2394199136@nixpkgs.nixlore.dev>
In-Reply-To: <350961@nixpkgs.nixlore.dev>
References: <350961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350961#pullrequestreview-2394199136
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just tested this. it brings chrome from not opening to opening and being able to browse. There's more work and [deps](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix) needed to bring chrome to a fully working state with all features (hardware acceleration etc).

But we should merge this to get it running. And I'll open a separate issue documenting those.

Reviewed-by: rhysmdnz <rhysmdnz@users.noreply.github.com>
