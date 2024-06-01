From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: make systemd service wait for BIND to be ready
Date: Sat, 01 Jun 2024 19:46:31 +0000
Message-ID: <316139.r2092166301@nixpkgs.nixlore.dev>
In-Reply-To: <316139@nixpkgs.nixlore.dev>
References: <316139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316139#pullrequestreview-2092166301
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

I'm kinda surprised that `named` appears to lack a command-line option for "no detaching", which would IMHO be a nicer solution than having `systemd` track the fork. But alas, there seems to be no way to keep `named` running in the foreground.

Reviewed-by: peti <peti@users.noreply.github.com>
