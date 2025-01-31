From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add juliusfreudenberger; teleport_15: 15.4.21 -> 15.4.26, teleport_16: 16.4.6 -> 16.4.14
Date: Fri, 31 Jan 2025 11:38:55 +0000
Message-ID: <376749.c2627001966@nixpkgs.nixlore.dev>
In-Reply-To: <376749@nixpkgs.nixlore.dev>
References: <376749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376749#issuecomment-2627001966
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #377534 landed, I rebased this branch.

These releases include gravitational/teleport#50399 and gravitational/teleport#50398 respectively, which contains an update of a library with security fixes ([CVE-2024-45338](https://github.com/advisories/GHSA-w32m-9786-jp63)).
Sadly, I cannot add the security label.
