From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add juliusfreudenberger; teleport_15: 15.4.21 -> 15.4.26, teleport_16: 16.4.6 -> 16.4.14
Date: Sun, 26 Jan 2025 10:28:37 +0000
Message-ID: <376749.c2614315750@nixpkgs.nixlore.dev>
In-Reply-To: <376749@nixpkgs.nixlore.dev>
References: <376749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376749#issuecomment-2614315750
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem: The patch was included in the go module but was needed for the webassets derivation.
