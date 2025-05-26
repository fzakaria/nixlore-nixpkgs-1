From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Mon, 26 May 2025 07:55:18 +0000
Message-ID: <397937.c2908899128@nixpkgs.nixlore.dev>
In-Reply-To: <397937@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#issuecomment-2908899128
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question, I don't know if there are other applications that already solved this.
You could add tests for all the binaries that support it.
I don't know if you can have multiple version tests or if you then need to write them by hand.
In this PR I refactored from the manual test to the version tests: https://github.com/NixOS/nixpkgs/pull/351666/files

As for the GUI spawning. We had a similar thing with a QT application yesterday and there the solution was an environment variable. For Java it seems to be this flag `-Djava.awt.headless=true` but I haven't tested it.
