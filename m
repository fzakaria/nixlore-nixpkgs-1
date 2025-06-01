From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 3.1.0 -> 3.4.1
Date: Sun, 01 Jun 2025 08:29:24 +0000
Message-ID: <412782.c2926809414@nixpkgs.nixlore.dev>
In-Reply-To: <412782@nixpkgs.nixlore.dev>
References: <412782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412782#issuecomment-2926809414
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz They only added a test case for *this* issue. Personally, I think waiting three hours in CI to look for any errors on startup is cheap/better as end-to-end coverage compared to suddenly having to run around reverting changes to stop users' deployments breaking.
