From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kDrive
Date: Sun, 07 Jun 2026 11:03:49 +0000
Message-ID: <380995.c4642299683@nixpkgs.nixlore.dev>
In-Reply-To: <380995@nixpkgs.nixlore.dev>
References: <380995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380995#issuecomment-4642299683
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nicolas-goudry, 

I updated my [personal kDrive derivation](https://github.com/FelixLusseau/NixFlakes/blob/main/modules/gui/kdrive.nix) to 3.8.5, and now opening the app for the first time redirects to the browser, so the authentication issue has been resolved.

Should we open a PR together, or suggest changes to this one (https://github.com/NixOS/nixpkgs/pull/483592) to add the package to Nixpkgs?  
It would be great not to have to rebuild the **heavy** kDrive locally at every dependency update, and to leave this privilege to the cache. 😅

My personal version is AI-generated, but works, so I think we can improve and simplify it combined to your one...
