From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] Build failure: `python3Packages.beautifulsoup4` on `staging` and `staging-next`
Date: Sat, 31 May 2025 12:28:58 +0000
Message-ID: <412556.c2925131526@nixpkgs.nixlore.dev>
In-Reply-To: <412556@nixpkgs.nixlore.dev>
References: <412556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412556#issuecomment-2925131526
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was bisected to the libxml2 bump. We'll disable the failing tests.
