From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] libfilezilla: 0.46.0 -> 0.47.0; filezilla: 3.66.5 -> 3.67.0
Date: Tue, 16 Apr 2024 05:01:42 +0000
Message-ID: <304427.c2058231637@nixpkgs.nixlore.dev>
In-Reply-To: <304427@nixpkgs.nixlore.dev>
References: <304427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304427#issuecomment-2058231637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: it's weird that the nix expression for filezilla contains some darwin conditionals but sets `platforms = platforms.linux;`
