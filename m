From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Mon, 14 Apr 2025 20:13:23 +0000
Message-ID: <354190.c2802877558@nixpkgs.nixlore.dev>
In-Reply-To: <354190@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#issuecomment-2802877558
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropped the formatting commit
rebased on staging
renamed flags to "withXXX"
made dependencies optional and generally more modular

manual doesn't compile but that seems because some tool internally is trying to pull xsl data from sourceforge.

I don't know if this really is important. Docs build, it's just the manual.
