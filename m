From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Fri, 01 Mar 2024 08:30:49 +0000
Message-ID: <292450.c1972740210@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-1972740210
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, I've looked into gentoo's [kdepim-meta](https://packages.gentoo.org/packages/kde-apps/kdepim-meta/dependencies) to add a bunch of akonadi stuff into `systemPackages`.

Just akonadi and kdepim-runtime should be enough I think, and maybe some additional providers if you need those. It does sound like it's time to build a kdepim module though.
