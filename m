From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: run JS test suite as part of the checks
Date: Tue, 18 Jun 2024 09:03:26 +0000
Message-ID: <313982.c2175584046@nixpkgs.nixlore.dev>
In-Reply-To: <313982@nixpkgs.nixlore.dev>
References: <313982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313982#issuecomment-2175584046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jun 17, 2024 at 05:35:40AM -0700, Antoine du Hamel wrote:
> @alyssais can you give more info regarding what's broken?

They no longer build on x86_64-linux.

(On current staging, nodejs_20 doesn't build either, but that wasn't introduced by this PR, rather by the OpenSSL upgrade, and nodejs has an upstream patch for it.)
