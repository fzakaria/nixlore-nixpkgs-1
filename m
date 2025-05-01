From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: 13.2 -> 13.6
Date: Thu, 01 May 2025 20:12:18 +0000
Message-ID: <403387.r2810611692@nixpkgs.nixlore.dev>
In-Reply-To: <403387@nixpkgs.nixlore.dev>
References: <403387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403387#pullrequestreview-2810611692
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs :)

Could you change your commit message, so it adheres to the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)?

Unfortunately, this does not build for me. I think `./nuget-deps.json` also needs updating, which means that following [this](https://nixos.org/manual/nixpkgs/stable/#generating-and-updating-nuget-dependencies) should fix it.

Let me know if you have any questions or need help!
