From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.0.3 -> 24.0.4
Date: Sat, 06 Apr 2024 13:18:13 +0000
Message-ID: <301941.c2041080094@nixpkgs.nixlore.dev>
In-Reply-To: <301941@nixpkgs.nixlore.dev>
References: <301941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301941#issuecomment-2041080094
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the contribution. As per the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), changes that cause mass rebuilds should go to staging.

Please note the potential issue of mass pings, and the way to rebase that avoids it:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging

Additionally, I'm not sure if there's some other prerequisites given that this is `mesa`, tagging @K900 in case
