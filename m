From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: check if ownership of datadir and config is correct
Date: Tue, 01 Apr 2025 17:57:29 +0000
Message-ID: <379581.r2733573710@nixpkgs.nixlore.dev>
In-Reply-To: <379581@nixpkgs.nixlore.dev>
References: <379581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379581#pullrequestreview-2733573710
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All in all I'm not sure why it is really necessary to have such checks, since Nextcloud itself already makes sure the correct ownership and permissions are applied.
If it's not the case, then it will complain and refuse to work.
I didn't read the linked issue though, so please take this comment with a grain of salt.
