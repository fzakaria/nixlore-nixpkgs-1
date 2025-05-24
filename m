From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Sat, 24 May 2025 18:08:09 +0000
Message-ID: <410379.rc2105896926@nixpkgs.nixlore.dev>
In-Reply-To: <410379.patch.f05a1313c81d@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev> <410379.patch.f05a1313c81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#discussion_r2105896926
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gfal2-python/default.nix b/pkgs/development/python-modules/gfal2-python/default.nix

This gfal2-python update should be backported, as it fixes `python313Packages.gfal2-python`.

@veprbl How do you feel about backporting this PR?
