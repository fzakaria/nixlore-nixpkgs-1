From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyload: add user/group options
Date: Fri, 09 Feb 2024 19:59:41 +0000
Message-ID: <287304.c1936525345@nixpkgs.nixlore.dev>
In-Reply-To: <287304@nixpkgs.nixlore.dev>
References: <287304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287304#issuecomment-1936525345
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `Umask` is much easier to override (just one option in the service configuration), and I personally don't have a need for it :shrug:.
