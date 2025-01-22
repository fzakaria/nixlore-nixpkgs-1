From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Wed, 22 Jan 2025 10:06:00 +0000
Message-ID: <350065.r2566751610@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#pullrequestreview-2566751610
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test works now and changes LGTM, thanks!

I was a bit bothered by making filesystem changes in `systemd.activationScript` and tried to replace it with `systemd.tmpfiles.rules` and `systemd.services.shoko.serviceConfig.ExecStartPre` but failed. Your solution with `StateDirectory` and `preStart` is much cleaner, nicely done.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
