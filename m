From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Mon, 02 Jun 2025 15:10:35 +0000
Message-ID: <410796.c2931194126@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2931194126
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As package maintainer I think switching to the master branch is the correct thing to do. (The b00f923911 commit was just reverted, so that should be bumped.)
> 
> Having an updateScript is fine by me but I'm unfamiliar with `unstableGitUpdater`, I assume the `tagPrefix` simply informs how to compose the "unstable-version" string?

 @toonn 
 
 You are correct.
 For your reference: https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/unstable-updater.nix#L137-L152
