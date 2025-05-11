From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: forgejo 10.x (for upgrading from gitea)
Date: Sun, 11 May 2025 12:53:45 +0000
Message-ID: <405960.c2869838487@nixpkgs.nixlore.dev>
In-Reply-To: <405960@nixpkgs.nixlore.dev>
References: <405960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405960#issuecomment-2869838487
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess one could use this screen in Forgejo `10.x` to manually migrate repositories one-by-one, but this will obviously not be viable for big instances. But by now, a competent instance admin should've migrated already anyways.

![Image](https://github.com/user-attachments/assets/41de416f-d189-439f-ac88-4284c924fe6c)

Should we recommend migrating in this way in the docs if users are otherwise stuck on Gitea `1.23.x`? This isn't documented upstream though.
