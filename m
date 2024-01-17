From: "sskver" <sskver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chadwm
Date: Wed, 17 Jan 2024 19:06:30 +0000
Message-ID: <281587.c1896462241@nixpkgs.nixlore.dev>
In-Reply-To: <281587@nixpkgs.nixlore.dev>
References: <281587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281587#issuecomment-1896462241
X-GitHub-Login: sskver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dwm package does not have Imlib2 as a package dependency, this is not a dwm or Imlib2 package related issue. 
Look into [overriding](https://ryantm.github.io/nixpkgs/using/overrides/) to include Imlib2 as a dependency for dwm.
