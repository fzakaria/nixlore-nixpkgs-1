From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 22 Dec 2024 21:36:13 +0000
Message-ID: <367370.c2558609608@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2558609608
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not certain which errors are the most sailent here; apologies I don't have a solid reproducer for what went wrong. For now I've set `networking.wireguard.useNetworkd = true;` and things are working again for now.

I mis-wrote this. I currently have `networking.wireguard.useNetworkd = false;` to get things working again. I may get time in the future to try it again and report back if there is anything in particular I should try or check.
