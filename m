From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 30 Jul 2024 17:55:38 +0000
Message-ID: <310474.c2258900565@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2258900565
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you said, you could use this as a `systemd --user` service. If this works this could be a viable workaround. 

OTOH, I think it would be ok to run this service as `root`, too, if necessary. I took a look at the `teamviewer` service, which also runs as root. Maybe this is a necessity for services providing screen control for others?
We use a sandbox for the application anyway.
