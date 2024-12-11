From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 256.8 -> 256.9
Date: Wed, 11 Dec 2024 23:17:34 +0000
Message-ID: <361862.c2537397878@nixpkgs.nixlore.dev>
In-Reply-To: <361862@nixpkgs.nixlore.dev>
References: <361862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361862#issuecomment-2537397878
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron There were some build errors due to other issues in staging but those seem fixed now. I'm fine with this as-is now. (systemd and systemdMinimal both build). 

Since Systemd 257 was released so quickly after this minor update I'm also fine just waiting for #356818 unless that will take a while.
