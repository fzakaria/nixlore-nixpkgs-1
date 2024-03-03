From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut 21.09.20 crash to desktop (NixOS 23.11)
Date: Sun, 03 Mar 2024 16:44:14 +0000
Message-ID: <290687.c1975226384@nixpkgs.nixlore.dev>
In-Reply-To: <290687@nixpkgs.nixlore.dev>
References: <290687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290687#issuecomment-1975226384
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > or backport the shotcut updates to 23.11. I'm not sure what's the preferred policy
> 
> the backporting guidelines are in [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).

This has to be done with care because of the dependencies to mlt and Qt.
