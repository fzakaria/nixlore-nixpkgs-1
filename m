From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.applet-window-buttons6 can't be built
Date: Sat, 22 Feb 2025 12:29:27 +0000
Message-ID: <382742.c2676178343@nixpkgs.nixlore.dev>
In-Reply-To: <382742@nixpkgs.nixlore.dev>
References: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742#issuecomment-2676178343
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopened this issue as we still have a build failure on hydra and the package is currently broken on master. So to close this you will either have to mark the packages as broken or you will actually have to include this fix in nixpkgs.

If you want to support the effort to fix this for everybody, please test my review my fix in #384233. 

@lz37 not sure what makes you believe "works for me" is a valid reason to close an issue for everybody...
