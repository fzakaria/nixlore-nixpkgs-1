From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: electron_32 -> electron
Date: Tue, 11 Mar 2025 10:20:42 +0000
Message-ID: <388734.c2713540871@nixpkgs.nixlore.dev>
In-Reply-To: <388734@nixpkgs.nixlore.dev>
References: <388734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388734#issuecomment-2713540871
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue here is that electron 32 is EOL and now it's failing to evaluate without `permittedInsecurePackages`. @andersk perhaps you want to upgrade upstream and cut a new release?
