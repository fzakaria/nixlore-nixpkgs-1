From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorscan: 5.4.10.1 -> 5.4.11
Date: Sat, 13 Apr 2024 19:41:41 +0000
Message-ID: <303207.c2053741081@nixpkgs.nixlore.dev>
In-Reply-To: <303207@nixpkgs.nixlore.dev>
References: <303207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303207#issuecomment-2053741081
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @vlaci, could you check this PR? It uses a more recent boost version directly here in nixpkgs. I believe this allows you to drop some override stuff around libcxx/boost from your pyperscan repo.
