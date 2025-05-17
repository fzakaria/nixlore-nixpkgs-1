From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: As of v257, transfer definitions should have the '.transfer' extension.
Date: Sat, 17 May 2025 02:02:20 +0000
Message-ID: <405074.c2887961336@nixpkgs.nixlore.dev>
In-Reply-To: <405074@nixpkgs.nixlore.dev>
References: <405074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405074#issuecomment-2887961336
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue can be reproduced by running `systemctl start systemd-sysupdate`, which doesn't require extra packages/steps to find the `systemd-sysupdate` binary.
