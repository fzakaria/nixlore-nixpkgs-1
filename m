From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should we run `.../node-packages/generate.sh` in batches instead of on every new package?
Date: Mon, 24 Jun 2024 00:07:49 +0000
Message-ID: <322064.c2185372464@nixpkgs.nixlore.dev>
In-Reply-To: <322064@nixpkgs.nixlore.dev>
References: <322064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322064#issuecomment-2185372464
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also modify `generate.sh` to support adding/updating specific attributes, but I'm not sure how difficult this would be to implement.
