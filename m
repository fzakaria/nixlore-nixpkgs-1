From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: 1.17.45 -> 1.18.3
Date: Thu, 17 Oct 2024 04:24:16 +0000
Message-ID: <347767.c2418469396@nixpkgs.nixlore.dev>
In-Reply-To: <347767@nixpkgs.nixlore.dev>
References: <347767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347767#issuecomment-2418469396
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't currently building on Darwin. It's not immediately obvious to me if this should be expected to build on Darwin or not, but with the 24.11 release coming up maybe worth either marking this broken on Darwin or marking it unsupported if that's the expectation.

I am happy to provide the build error if you'd like to see it but I don't have time to dig into it myself right now.
