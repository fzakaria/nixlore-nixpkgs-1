From: "brumik" <brumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Sat, 22 Feb 2025 16:16:10 +0000
Message-ID: <289473.c2676286485@nixpkgs.nixlore.dev>
In-Reply-To: <289473@nixpkgs.nixlore.dev>
References: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473#issuecomment-2676286485
X-GitHub-Login: brumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's correct, then I might have an issue in the config.

To the original issue: 
I think this package could use an improvement. I would like to see to have a similar interface than other services and I do not think it is too hard to make it so. 

I think we could add options for:
- port
- address
- dataDir
- openFirewall

I would be happy to do the update(s) but I had no contribution to nixpkgs yet, and I am not entirely sure how testing process works yet, so might take some time to open a PR.
