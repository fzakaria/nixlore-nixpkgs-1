From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fadein: init at 5.0.13
Date: Sat, 22 Aug 2026 23:09:59 +0000
Message-ID: <416572.c5383085020@nixpkgs.nixlore.dev>
In-Reply-To: <416572@nixpkgs.nixlore.dev>
References: <416572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416572#issuecomment-5383085020
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't seem to happen before but it looks like importing crashed fadein when it wasn't run through cli, and this seems to fix it. Same as the usual file picker issues we have I guess
