From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eww: 0.5.0 -> 0.6.0; other cleanup
Date: Wed, 24 Apr 2024 16:37:17 +0000
Message-ID: <305784.r2020401795@nixpkgs.nixlore.dev>
In-Reply-To: <305784@nixpkgs.nixlore.dev>
References: <305784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305784#pullrequestreview-2020401795
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

running `eww -V` will return `0.5.0`, this is due to the cargo version being out of date for the 0.6.0 release tag, it got updated in https://github.com/elkowar/eww/commit/8397744f403c87ab39523b4bf9e0216ad444f1bb
The new functionality is present.

Reviewed-by: w-lfchen <w-lfchen@users.noreply.github.com>
