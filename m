From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua.tests.checkSetupHook: test lua setup hook for http package
Date: Tue, 02 Apr 2024 10:17:42 +0000
Message-ID: <300905.c2031616384@nixpkgs.nixlore.dev>
In-Reply-To: <300905@nixpkgs.nixlore.dev>
References: <300905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300905#issuecomment-2031616384
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That iteration of staging-next is in master already, and knot-resolver got a workaround that at least lets you use it without `luajitPackages.http` (as most people don't use it, I think).
