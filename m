From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Tue, 04 Feb 2025 09:21:06 +0000
Message-ID: <302688.c2633319131@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2633319131
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For git only the GUI needs it https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git/default.nix#L84
> 
> IMO, just take that from PATH, too. Also reduces rebuild counts.

False. All of Git needs it. It patches `connect.c`.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git/default.nix#L62
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git/ssh-path.patch
