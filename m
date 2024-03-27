From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HUGE output size of `python311Packages.jupyter-server` on Darwin
Date: Wed, 27 Mar 2024 13:49:12 +0000
Message-ID: <299427.c2022819209@nixpkgs.nixlore.dev>
In-Reply-To: <299427@nixpkgs.nixlore.dev>
References: <299427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299427#issuecomment-2022819209
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting and finding out.
I noticed that the transfer of jupyter-server was notably slow during distributed builds. But I'm surprised that this happened.
