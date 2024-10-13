From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: initialize appconfig
Date: Sun, 13 Oct 2024 09:55:18 +0000
Message-ID: <348222.c2408909312@nixpkgs.nixlore.dev>
In-Reply-To: <348222@nixpkgs.nixlore.dev>
References: <348222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348222#issuecomment-2408909312
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to me. I think we should still document how to do this, noting the caveat, and I'm fine with keeping it out of the module.

(this is of course unfortunately a common problem among a certain class of web apps... I'd be interested in a tool where you could declaratively specify your intended configuration, and then have commands to 'apply' it (including deletions), but also a 'diff' to discover any changes that might have been made from the interactive UI)
