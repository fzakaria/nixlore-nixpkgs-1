From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] yt-dlp: fix impersonation with curl-cffi
Date: Tue, 03 Jun 2025 11:52:32 +0000
Message-ID: <413385.c2934881708@nixpkgs.nixlore.dev>
In-Reply-To: <413385@nixpkgs.nixlore.dev>
References: <413385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413385#issuecomment-2934881708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems rather hacky. Are there blockers that prevent to actually fix the packages? What are those? Maybe I can provide a few hints to fix them?

Also can we add some passthru.tests to more easily notice those breakages?
