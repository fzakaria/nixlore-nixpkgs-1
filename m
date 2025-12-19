From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd does not manage hardware watchdog
Date: Fri, 19 Dec 2025 23:39:49 +0000
Message-ID: <370446.c3677012295@nixpkgs.nixlore.dev>
In-Reply-To: <370446@nixpkgs.nixlore.dev>
References: <370446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370446#issuecomment-3677012295
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have RFC0042-style options for `system.conf` for both stage 1 and stage 2. 🎉  But the `systemd.watchdog` options were removed in the process (493f1339b026de47fdaca57f37d881530795935d). I think it would be nice to resurrect the `systemd.watchdog` options and use them to set both the systemd and initrd config.
