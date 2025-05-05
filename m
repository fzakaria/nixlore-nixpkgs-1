From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.akregator: Internal Browser Renderer Is Blank/Corrupted
Date: Mon, 05 May 2025 05:22:35 +0000
Message-ID: <404277.c2849943824@nixpkgs.nixlore.dev>
In-Reply-To: <404277@nixpkgs.nixlore.dev>
References: <404277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404277#issuecomment-2849943824
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah looks like https://bugreports.qt.io/browse/QTBUG-135786

That's exactly the bug! Thank you so much for pointing me in the right direction. I suppose the Nix version is new enough that this is the first time I encountered it. Should I close this as `Not Planned`?
