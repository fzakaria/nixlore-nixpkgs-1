From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] zed-editor: remove package
Date: Thu, 22 Aug 2024 16:27:38 +0000
Message-ID: <336568.c2305175837@nixpkgs.nixlore.dev>
In-Reply-To: <336568@nixpkgs.nixlore.dev>
References: <336568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336568#issuecomment-2305175837
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > EDIT: Might be worth mentioning the MSRV in the error that the removed package throws to make it clear why it's not updated.
> 
> Sorry but what is MSRV ? Do you have a suggestion to change the message ?

MSRV means "minimum supported Rust version". I think the message that you used in your PR description works quite fine: "newer versions cannot be backported as they require rust>=1.80 which is not present on this channel"
