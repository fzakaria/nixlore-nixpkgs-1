From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Mon, 20 May 2024 21:46:41 +0000
Message-ID: <312472.c2121264714@nixpkgs.nixlore.dev>
In-Reply-To: <312472@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#issuecomment-2121264714
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to wait with the merge until after the branch-off since this is a breaking change and thus unfortunately too late for 24.05. 

Edit: Just noticed that it's not really a breaking change since a warning is issued and old configs are handled properly. Is adding this allowed in the current release phase?
