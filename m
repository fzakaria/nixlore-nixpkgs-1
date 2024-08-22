From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud adminPassFile
Date: Thu, 22 Aug 2024 12:02:03 +0000
Message-ID: <336415.c2304496742@nixpkgs.nixlore.dev>
In-Reply-To: <336415@nixpkgs.nixlore.dev>
References: <336415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336415#issuecomment-2304496742
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, while this command runs, everybody can read the admin password since the cmdline is world-readable (also it's only read on the very first install because Nextcloud demands it and ignored later). So I think it's better anyways to immediately change the password in the UI after provisioning.

If @stuebinm's fix works, I'm happy to accept a PR (preferably with a test) for this.

> 'm honestly not sure why these arguments are handled with this much abstraction on top, but I won't question it

Probably just grown historically :shrug:
