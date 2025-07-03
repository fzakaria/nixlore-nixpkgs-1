From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:16:34 +0000
Message-ID: <411958.c3031709407@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031709407
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think skipping a test is that easy here, would need patching I guess. We could default numa to false entirely for the moment?

It might make the most sense if you were doing the bug report, @ma27, because... I don't have that kind of a beast of a machine to replicate this :D. What the hell is that? 100's of cores and 1.5 TB memory?
