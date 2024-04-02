From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua.tests.checkSetupHook: test lua setup hook for http package
Date: Tue, 02 Apr 2024 10:11:32 +0000
Message-ID: <300905.c2031604515@nixpkgs.nixlore.dev>
In-Reply-To: <300905@nixpkgs.nixlore.dev>
References: <300905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300905#issuecomment-2031604515
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM too. Also successfully built `knot-resolver` too.

Let's land this. I'll leave it up to @vcunat  to possibly cherrypick this into `staging-next` in case channels are blocked without this fix.
