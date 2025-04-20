From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: patch out advertisement in --help message
Date: Sun, 20 Apr 2025 08:25:31 +0000
Message-ID: <400183.c2817060281@nixpkgs.nixlore.dev>
In-Reply-To: <400183@nixpkgs.nixlore.dev>
References: <400183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400183#issuecomment-2817060281
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with any other open-source package in nixpkgs that has an advertisement like this; this usually only happens in binary-only redistributable software where it's expected to be very difficult to change it's behaviour

However, nixpkgs does regularly patch out other user-hostile behaviours like telemetry ([ex](https://github.com/NixOS/nixpkgs/blob/31dac92988dd79d638feaa70569c2a4d56c40356/pkgs/by-name/se/selenium-manager/disable-telemetry.patch)) and auto-updates or update reminders ([ex](https://github.com/NixOS/nixpkgs/blob/31dac92988dd79d638feaa70569c2a4d56c40356/pkgs/by-name/py/pyradio/package.nix#L33)).
