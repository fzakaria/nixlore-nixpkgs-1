From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 00:02:59 +0000
Message-ID: <324911.c2274561612@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274561612
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making the NixOS shell scripts be strictly POSIX‐compatible would make them [*incomprehensibly* worse](http://www.etalabs.net/sh_tricks.html) and harder to maintain. As someone who has spent more time writing strictly POSIX shell scripts than most, that’s just not a serious proposal.

(Unfortunately I’m not sure myself how garbage collection interfaces with bootloader entries, but I’m sure someone else will know, especially if you ask around on Matrix.)
