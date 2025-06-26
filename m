From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Thu, 26 Jun 2025 19:07:12 +0000
Message-ID: <418507.c3009631186@nixpkgs.nixlore.dev>
In-Reply-To: <418507@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#issuecomment-3009631186
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll ask about making a better way to disable the update check dialog. I don't think the others should be included upstream.

a relatively common way is to just expose an env variable  to allow that sort of thing to be skipped. a recent example from `claude-code`: https://github.com/NixOS/nixpkgs/blob/53b8a4618934db6cbcc02359ccfd49ef034f782a/pkgs/by-name/cl/claude-code/package.nix#L31-L34
