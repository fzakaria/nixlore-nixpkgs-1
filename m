From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] hextazy, fancy-cat, prometheus-solaredge-exporter, wcc: fix source hash
Date: Sat, 17 May 2025 21:40:13 +0000
Message-ID: <408152.c2888595517@nixpkgs.nixlore.dev>
In-Reply-To: <408152@nixpkgs.nixlore.dev>
References: <408152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408152#issuecomment-2888595517
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi just checking on this, i've seen you've marked fancy-cat as broken because it fetches github dependencies, i'm just trying to understand why this is a problem, i've fixed them all to a specific commit so it may be reproducible
What should i do to "unbreak" it?
