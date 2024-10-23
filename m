From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: use 'immich' as syslog identifier
Date: Wed, 23 Oct 2024 14:12:09 +0000
Message-ID: <350551.c2432344459@nixpkgs.nixlore.dev>
In-Reply-To: <350551@nixpkgs.nixlore.dev>
References: <350551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350551#issuecomment-2432344459
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html
```
SyslogIdentifier=

    Sets the process name ("syslog tag") to prefix log lines sent to the logging system or the kernel log buffer with. If not set, defaults to the process name of the executed process. This option is only useful when StandardOutput= or StandardError= are set to journal or kmsg (or to the same settings in combination with +console) and only applies to log messages written to stdout or stderr.
```

> We use nixos/immich for the commit message

thanks for the reminder, I've messed it up with HM. It can be fixed on squash (to avoid a wasteful push) via github's UI. I can do it with your approval or you can.
