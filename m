From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Vesktop
Date: Mon, 04 Mar 2024 07:45:49 +0000
Message-ID: <293083.c1975912956@nixpkgs.nixlore.dev>
In-Reply-To: <293083@nixpkgs.nixlore.dev>
References: <293083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293083#issuecomment-1975912956
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is a *very* well known issue (privatenumber/tsx#421). What is curious to me is that, it appears that Vesktop already uses tsx 4.7.0, and shouldn't be affected by this at all... :thinking: Unstable also works, which means there is a diff somewhere between 23.11 and unstable that's breaking this build
