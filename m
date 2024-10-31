From: "fjij" <fjij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotestsum: 1.11.0 -> 1.12.0
Date: Thu, 31 Oct 2024 18:15:11 +0000
Message-ID: <349366.c2450537833@nixpkgs.nixlore.dev>
In-Reply-To: <349366@nixpkgs.nixlore.dev>
References: <349366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349366#issuecomment-2450537833
X-GitHub-Login: fjij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add `proxyVendor = true` in order to get the vendor hash to calculate properly.
