From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedit: 5.2.0 -> 5.6.0-unstable-2023-11-19, adopt and rewrite
Date: Mon, 22 Apr 2024 21:30:12 +0000
Message-ID: <297255.c2070985235@nixpkgs.nixlore.dev>
In-Reply-To: <297255@nixpkgs.nixlore.dev>
References: <297255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297255#issuecomment-2070985235
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lets see if the upstream repository is flaky:

@ofborg build jedit jedit.passthru.tests
