From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Mon, 02 Sep 2024 14:32:06 +0000
Message-ID: <336454.c2324888210@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2324888210
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 0,0294056 AUD: I'm maintaining a multiple-version package that uses upstream Wiki pages that detail the changes between each version: https://github.com/NixOS/nixpkgs/blob/7bc85af0c5da0cd45a47256180af6969a21d8814/pkgs/applications/virtualization/xen/generic/default.nix#L696
Branch 4.19 will show the changes between 4.18 and 4.19, branch 4.18 will show the changes between 4.17 and 4.18, and so on. I imagined this would be more useful for people who are pinning their versions, as they know exactly what's new in that specific release.

An alternative to this would be to use `https://xenbits.xenproject.org/gitweb/?p=xen.git;a=blob_plain;f=CHANGELOG.md;hb=HEAD`, but it's a bit ugly and also shows unreleased changes.
