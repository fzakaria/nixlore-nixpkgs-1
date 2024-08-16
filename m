From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: don't allow `emergencyAccess` to be null
Date: Fri, 16 Aug 2024 19:40:38 +0000
Message-ID: <335047.c2294103661@nixpkgs.nixlore.dev>
In-Reply-To: <335047@nixpkgs.nixlore.dev>
References: <335047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335047#issuecomment-2294103661
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wdyt about splitting the option into two instead: .emergencyAccess (type bool) and .emergencyAccessPasswd (type passwdEntry)? (Naming up to you.)

I don't think we should do this. On top of being a breaking change, it just needlessly clutters the options namespace.

Other than that, I don't particularly care whether we remove `null` or have it disable access.
