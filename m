From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ente Auth
Date: Tue, 22 Oct 2024 21:54:00 +0000
Message-ID: <336291.c2430385588@nixpkgs.nixlore.dev>
In-Reply-To: <336291@nixpkgs.nixlore.dev>
References: <336291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336291#issuecomment-2430385588
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not added. not yet published, not yet distributed. can you give me a url to verify your claim?

[Here](https://search.nixos.org/packages?channel=unstable&show=ente-auth) and [here](https://nixpk.gs/pr-tracker.html?pr=339059). It was in #339059, which was merged 3 weeks ago, so it has already been distributed on the nixos-unstable channel (which lags roughly 3 days behind master). From the discussion in #350413, it seems like this package won't be backported, so you'll have to wait until 24.11 if you want it in a stable release (though you can manually pull in a dep from nixpkgs-unstable if you want it sooner).
