From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Mon, 23 Sep 2024 14:52:37 +0000
Message-ID: <343975.c2368527749@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2368527749
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think any transient unit should be ignored. Not just mounts

E.g. Gnome creates `.scope` units for each application.   `systemd-run` creates `.service` units for each invocation.  These are things we don't want to stop during `stc`
