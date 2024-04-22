From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud: `Failed to get an iterator for log entries: Logreader application only supports "file" log_type`
Date: Mon, 22 Apr 2024 16:45:07 +0000
Message-ID: <306003.c2070189568@nixpkgs.nixlore.dev>
In-Reply-To: <306003@nixpkgs.nixlore.dev>
References: <306003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306003#issuecomment-2070189568
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I would prefer reading my logs in the journal/syslog and do not really care about the built-in logreader app. Is it possible to restore this behavior? I was also looking at the `systemd` logging backend, but it seems to require a php extension that is not currently in nixpkgs.
