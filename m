From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grumphp: fix build by changing vendorHash
Date: Sat, 23 Nov 2024 13:01:35 +0000
Message-ID: <358395.c2495472607@nixpkgs.nixlore.dev>
In-Reply-To: <358395@nixpkgs.nixlore.dev>
References: <358395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358395#issuecomment-2495472607
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect these were generated before apcu flag was disabled in https://github.com/NixOS/nixpkgs/pull/343762
