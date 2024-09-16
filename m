From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Mon, 16 Sep 2024 18:18:00 +0000
Message-ID: <335779.c2353597792@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779#issuecomment-2353597792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is a hash mismatch from the FOD, that it because the AUR people have released a new patch. Running the `updateScript` should fix it. I will push a commit soon.

You are pinning the Git commit so it must be something else – either the Nautilus version changed after you made the PR (not likely since it was [last updated](https://github.com/NixOS/nixpkgs/commit/ca3b765cfbb69f5324ce07266ad471522c7423bb) 4 months ago) or the patch generation is non-deterministic.

Try going back to the previous version and compare the patch output with the original hash against the one you get if you set a new hash (set the hash to an empty string and then let Nix tell you the new hash).
