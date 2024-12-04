From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: eval for pkgsStatic
Date: Wed, 04 Dec 2024 08:38:14 +0000
Message-ID: <361529.c2516556485@nixpkgs.nixlore.dev>
In-Reply-To: <361529@nixpkgs.nixlore.dev>
References: <361529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361529#issuecomment-2516556485
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your change to supportedSystems broke ofborg's eval.

> What do we need to do to make this reality (and useful)?

It seems useful in its current form. I don't think we will need to count rebuilds for pkgsStatic, since we usually try to avoid conditional patches.
