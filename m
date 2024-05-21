From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Tue, 21 May 2024 21:51:50 +0000
Message-ID: <312472.c2123499737@nixpkgs.nixlore.dev>
In-Reply-To: <312472@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#issuecomment-2123499737
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the idea of these `*Config` options that we could have abstractions in sibling options that get rendered into the `*Config` option? Granted, I guess that hasn't actually happened yet, or else this PR wouldn't be possible.
