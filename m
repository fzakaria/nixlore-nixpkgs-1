From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.30.5 -> 1.31.0
Date: Tue, 09 Jul 2024 16:01:15 +0000
Message-ID: <325711.c2218087720@nixpkgs.nixlore.dev>
In-Reply-To: <325711@nixpkgs.nixlore.dev>
References: <325711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325711#issuecomment-2218087720
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 
> 
> This was caused by #318933. For some reason the backup test has its backup directory set to `/var/lib/vaultwarden` which is now also the default directory for `stateVersion` >= 24.11. This should only affect the test unless people changed the default `/var/backup/vaultwarden` path.

That doesn't explain the test succeeding on master but failing for this PR.
