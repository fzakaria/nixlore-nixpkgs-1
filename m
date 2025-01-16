From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Jan 2025 15:29:23 +0000
Message-ID: <373790.c2596033140@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2596033140
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***Caveat:** I got the `PYTHONPATH` by entering a nix shell for the package, which is to say that I gave you the `PYTHONPATH` used at build-time. Those items aren't all necessarily what python has access to at *run*time.

Nevertheless, this is almost certainly the problem. I'll see what I can do.
