From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: remove references to dev outputs
Date: Mon, 25 Mar 2024 10:18:07 +0000
Message-ID: <298685.c2017659875@nixpkgs.nixlore.dev>
In-Reply-To: <298685@nixpkgs.nixlore.dev>
References: <298685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298685#issuecomment-2017659875
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I found my answer at: https://discourse.nixos.org/t/whats-the-difference-between-removereferencesto-and-nukereferences/35075 

Also @SuperSandro2000 , could you show please which references were there before and after this change? I'd like to spare my self building this package on the `staging`. Also, I would like to know where those references are retained in `$out`.. Perhaps this is something that can be discussed with upstream, like [this patch](https://github.com/scipy/scipy/commit/dd50ac9d98dbb70625333a23e3a90e493228e3be.patch) that wasn't accepted upstream.
