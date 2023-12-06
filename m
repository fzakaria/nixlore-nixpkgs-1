From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler: fix hash
Date: Wed, 06 Dec 2023 00:22:20 +0000
Message-ID: <272373.rc1416462625@nixpkgs.nixlore.dev>
In-Reply-To: <272373.rc1416392899@nixpkgs.nixlore.dev>
References: <272373@nixpkgs.nixlore.dev> <272373.rc1416392899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272373#discussion_r1416462625
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -24,7 +24,7 @@ in rec {
>        # "Server does not allow request for unadvertised object"
>        deepClone = true;

I think we’re gonna keep having issues every time they push commits to that repo, so I don’t think we can wait till 0.9.4 to fix it

If you’re interested in investigating further you can set `fetchSubmodules = false;`, otherwise I’ll take a proper look at this when I’m at home later
