From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoCheckHook: proof of concept of fix for the test-threads issue
Date: Fri, 27 Dec 2024 17:48:49 +0000
Message-ID: <368593.c2563908112@nixpkgs.nixlore.dev>
In-Reply-To: <368593@nixpkgs.nixlore.dev>
References: <368593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368593#issuecomment-2563908112
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plan to first test with the affected packages, and if I get success with them I rebase this PR to staging because of the amount of rebuilds. That way I do not have to run reviewd in rounds because of the amount of packages.
