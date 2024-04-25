From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indi-full: Indi 3rdparty refactor
Date: Thu, 25 Apr 2024 19:18:01 +0000
Message-ID: <306650.c2078010307@nixpkgs.nixlore.dev>
In-Reply-To: <306650@nixpkgs.nixlore.dev>
References: <306650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306650#issuecomment-2078010307
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Regarding the r-ryantm bot, I don't think it fixes it. I think indilib needs a `passthru.updateScript` that also updates the indi-3rdparty repo. I wanted to look into this after these changes are merged. Since the 23.05 release is soon no breaking changes are supposed to be merged (I think this would probably count as one).
