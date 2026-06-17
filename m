From: "cyrneko" <cyrneko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Wed, 17 Jun 2026 09:51:12 +0000
Message-ID: <344911.c4728387948@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-4728387948
X-GitHub-Login: cyrneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, the workaround y'all are looking for is running `systemctl --user restart xdg-desktop-portal.service` once after every login. I'm still investigating why portals are broken in this way exactly in #532476 but for the time being this works.
