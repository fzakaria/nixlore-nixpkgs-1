From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timesyncd: default explicit config to the empty list
Date: Mon, 19 Aug 2024 13:16:59 +0000
Message-ID: <335802.r2245519108@nixpkgs.nixlore.dev>
In-Reply-To: <335802@nixpkgs.nixlore.dev>
References: <335802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335802#pullrequestreview-2245519108
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good but I would prefer the approach of my own PR #335755 which does not break compatibility for those already setting `networking.timeServers` to something different than the default value.
