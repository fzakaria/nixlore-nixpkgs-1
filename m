From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove dead patch causing failures on BSDs
Date: Mon, 16 Dec 2024 16:13:53 +0000
Message-ID: <360044.c2546050367@nixpkgs.nixlore.dev>
In-Reply-To: <360044@nixpkgs.nixlore.dev>
References: <360044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360044#issuecomment-2546050367
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why it is taking so long for gettext to filter from staging to master?
Right now anyone wanting to use pkgsLLVM has to pin to the commit before this one so it's not an ideal situation.
