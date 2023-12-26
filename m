From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: configurable package and extraPackages
Date: Tue, 26 Dec 2023 19:54:57 +0000
Message-ID: <276525.c1869743816@nixpkgs.nixlore.dev>
In-Reply-To: <276525@nixpkgs.nixlore.dev>
References: <276525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276525#issuecomment-1869743816
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh.  This doesn't seem to work.

The `restartTriggers` option is handled by nix, not systemd.  However, according to #246611, it just doesn't work for user services.

Now that I look at the options, `restartIfChanged` also defaults to true, so that also doesn't seem to work on user services.
