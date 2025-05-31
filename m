From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: build against system jemalloc [second try]
Date: Sat, 31 May 2025 10:31:30 +0000
Message-ID: <411265.c2924903153@nixpkgs.nixlore.dev>
In-Reply-To: <411265@nixpkgs.nixlore.dev>
References: <411265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411265#issuecomment-2924903153
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed this to a less invasive approach of enabling the nonprefixed feature using substituteInPlace.
Everyone, please review again :)
