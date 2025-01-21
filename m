From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: freezes
Date: Tue, 21 Jan 2025 14:09:42 +0000
Message-ID: <375503.c2604839165@nixpkgs.nixlore.dev>
In-Reply-To: <375503@nixpkgs.nixlore.dev>
References: <375503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375503#issuecomment-2604839165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I manually move config from "/home/thatoo/.local/share/Nextcloud" to "/home/thatoo/.config/Nextcloud" before opening, then I don't get this logs but after rebooting the computer, then it comes back.

That is a harmless but annoying upstream bug that they are not fixing. https://github.com/nextcloud/desktop/issues/6201

> After sometime using nextcloud-client, it freezes and I have to close the process (kill) and reopen it.

Cannot reproduce with normal usage on Plasma 6.

> move between the different nexctcloud accounts and force sync (for example)

Is that required? What if you just switch accounts or just force a sync?

> I'm using Cosmic.

Isn't that alpha?
