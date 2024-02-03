From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Sat, 03 Feb 2024 16:26:59 +0000
Message-ID: <285888.c1925374686@nixpkgs.nixlore.dev>
In-Reply-To: <285888@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1925374686
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ONLYOFFICE versions past 7.2 are completely inoperable on wlroots (and they don't seem interested in fixing it), which is why the package was split in the first place. `onlyoffice-bin` is kept as-is for compatibility, while `onlyoffice-bin_latest` is updated. Over time, I would expect the two to continue to diverge, so I'm not sure combining them would be good in the long term. (And the idea is that if they were to decided to fix it we could just make the newer version be the definitive one and un-split them)

But you are correct on the throw alias, I have now added it.
