From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Mon, 16 Sep 2024 17:31:29 +0000
Message-ID: <335779.c2353510968@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779#issuecomment-2353510968
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 335779` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages failed to build

~~The [failure message](https://github.com/NixOS/nixpkgs/pull/335779/checks?check_run_id=30201566551) is evident: there is a hash mismatch from the FOD, that it because the AUR people have released a new patch. Running the `updateScript` should fix it. I will push a commit soon.~~ Update: this is incorrect, see the comments below.

As stated in the review comment, I am actually fine for this PR to be closed if it proves to be a maintenance burden. Simply leaving this in the nixpkgs closed PR list may help others who want the functionality like me.
