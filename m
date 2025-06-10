From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-identity-broker: fix runtime link errors, add sensible JVM memory & GC-options
Date: Tue, 10 Jun 2025 08:14:17 +0000
Message-ID: <413017.c2958113327@nixpkgs.nixlore.dev>
In-Reply-To: <413017@nixpkgs.nixlore.dev>
References: <413017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413017#issuecomment-2958113327
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so i have 1:1 copied your package.nix and now it seems to work, so i have missed something

EDIT: I'm also using -Djava.net.useSystemProxies=true
