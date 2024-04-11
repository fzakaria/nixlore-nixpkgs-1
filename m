From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add cjson to obs-studio so RIST support is enabled
Date: Thu, 11 Apr 2024 13:15:54 +0000
Message-ID: <302830.c2049672146@nixpkgs.nixlore.dev>
In-Reply-To: <302830@nixpkgs.nixlore.dev>
References: <302830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302830#issuecomment-2049672146
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked at the obs-studio code, but I can't find any use of cJSON.
If obs-studio does not have the problems reported in the issue, I think cJSON should be managed by librist.
Since obs-studio depends on the librist itself, I don't think it will break even if the librist no longer depends on cjson.

Regarding 291842, this PR obviously adds too many packages.
Frankly, I would not care if cjson was added or not.
