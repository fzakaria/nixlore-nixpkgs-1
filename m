From: "sysvinit" <sysvinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: make runtime directory world-readable
Date: Mon, 25 Nov 2024 09:33:16 +0000
Message-ID: <358930.c2497411039@nixpkgs.nixlore.dev>
In-Reply-To: <358930@nixpkgs.nixlore.dev>
References: <358930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358930#issuecomment-2497411039
X-GitHub-Login: sysvinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a more concrete motivation: I have a monitoring script which uses vtysh to inspect the status of FRR, and the monitoring system runs as an unprivileged user. I would like to avoid using sudo to elevate to unrestricted root privileges within a monitoring script, when adding a supplementary group to the monitoring user would suffice.
