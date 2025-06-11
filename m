From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Wed, 11 Jun 2025 20:17:36 +0000
Message-ID: <385295.c2964035882@nixpkgs.nixlore.dev>
In-Reply-To: <385295@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#issuecomment-2964035882
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't know how else i could be setting it?

Like if you set `ND_MUSICFOLDER` or something. Yeah this is a super interesting problem! Is your music folder a volume mount? And is it maybe that navidrome starts before the mount and so it gets the shadowed folder behind the mount? Grasping at straws now.
