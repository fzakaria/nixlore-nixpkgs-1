From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Thu, 16 Jan 2025 06:22:45 +0000
Message-ID: <359496.c2594628185@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#issuecomment-2594628185
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to pull in another reviewer who is familiar with fonts.
> 
> I think you should check out the release from github and build it with `fontforge`. That's how the release zip files are generated. See `pkgs/by-name/ne/newcomputermodern` for an example.
> 
> (I also think this is why the build wasn't installing the right fonts in the first place.)

About the wrong fonts being installed, I was the one who did the wrong thing installing the fonts used in the build process rather than the final output font.
