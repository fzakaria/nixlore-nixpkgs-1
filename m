From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: configure redis by default
Date: Thu, 03 Jul 2025 09:11:31 +0000
Message-ID: <421813.c3031502678@nixpkgs.nixlore.dev>
In-Reply-To: <421813@nixpkgs.nixlore.dev>
References: <421813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421813#issuecomment-3031502678
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin do you have an opinion on this?

The rationale that @SuperSandro2000 gave me for this is doing https://docs.nextcloud.com/server/31/admin_manual/configuration_files/files_locking_transactional.html via Redis is the most sensible option.
