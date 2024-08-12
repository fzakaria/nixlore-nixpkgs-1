From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.05] vaultwarden: 1.30.5 -> 1.31.0 -> 1.32.0
Date: Mon, 12 Aug 2024 10:35:50 +0000
Message-ID: <334099.c2283620642@nixpkgs.nixlore.dev>
In-Reply-To: <334099@nixpkgs.nixlore.dev>
References: <334099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334099#issuecomment-2283620642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't realize we need a newer Rust. In that case we might just want to apply the security fixes as patches.

As already mentioned, I am not going to invest any time into such activities. 

> Also, please use git cherry-pick -x.

To late now. Also the information in there would be incorrect anyway, since I cherry-picked from my forked branches.

---

@ofborg build vaultwarden
