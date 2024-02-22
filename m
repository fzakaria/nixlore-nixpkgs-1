From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution: on Sway, adding calendars to Gnome-calendar fails with strange error
Date: Thu, 22 Feb 2024 10:02:44 +0000
Message-ID: <290610.c1959098094@nixpkgs.nixlore.dev>
In-Reply-To: <290610@nixpkgs.nixlore.dev>
References: <290610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290610#issuecomment-1959098094
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll need `programs.evolution.enable=true;` to enable the daemon.
