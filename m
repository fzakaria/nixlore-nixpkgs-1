From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {easytier,lightningcss,minijinja,proto,qir-runner,tooling-language-server}: fix aarch64-linux build
Date: Tue, 11 Mar 2025 11:16:41 +0000
Message-ID: <387733.c2713746176@nixpkgs.nixlore.dev>
In-Reply-To: <387733@nixpkgs.nixlore.dev>
References: <387733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387733#issuecomment-2713746176
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, that's the right fix, not adding another name for the compiler that might or might not match what upstream is trying to use.
