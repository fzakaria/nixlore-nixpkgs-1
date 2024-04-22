From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud: `Failed to get an iterator for log entries: Logreader application only supports "file" log_type`
Date: Mon, 22 Apr 2024 17:57:46 +0000
Message-ID: <306003.c2070446470@nixpkgs.nixlore.dev>
In-Reply-To: <306003@nixpkgs.nixlore.dev>
References: <306003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306003#issuecomment-2070446470
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid any misunderstanding: you mean the error from above, right?
Because https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/logging_configuration.html#syslog states it still works (and it does on my setup as well).
The one above is only about the logreader app which happens do be enabled by default.
