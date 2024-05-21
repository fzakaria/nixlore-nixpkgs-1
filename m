From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Tue, 21 May 2024 10:07:35 +0000
Message-ID: <312472.c2122262412@nixpkgs.nixlore.dev>
In-Reply-To: <312472@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#issuecomment-2122262412
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's somewhat invasive, so I don't think we should put it into 24.05 (also, I'll be gone for the rest of the week and I don't want to deal with urgent issues because the release date is approaching).
My plan is:
* assuming everybody agrees, merge after branchoff of 24.05
* drop the backwards compat stuff right after 24.11 branchoff.
