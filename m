From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: 1.43.0 -> 1.43.2 and add systemd-journal plugin
Date: Mon, 30 Oct 2023 09:41:31 +0000
Message-ID: <264234.c1784820398@nixpkgs.nixlore.dev>
In-Reply-To: <264234@nixpkgs.nixlore.dev>
References: <264234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264234#issuecomment-1784820398
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rename the second commit: `nixos/services/netdata: add systemd-journald plugin as a privileged wrapper` ?

Can you drop in the first commit the reference to `default.nix`, it bring no useful information, for inspiration, I recommend you to take a look at the `git log`.

Ideally, also please reference documentation about systemd journal plugin inside the first commit and the second commit, especially to justify the capabilities bits you chose for the journal wrapper.

Thank you!
