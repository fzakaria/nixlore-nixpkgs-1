From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Tue, 09 Jan 2024 17:51:17 +0000
Message-ID: <278454.c1883520374@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1883520374
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @litchipi does it fail hard? Or is it a soft fail surfaced in the UI but otherwise not bringing down the service? If the latter, I'd say it's fine to leave it as a TODO for a future PR.

In the normal usage of Mealie it's not really noticeable (see my previous comment where I tested the app without noticing it :D )
You "just" get a stacktrace in the journal when hitting a place in the app where Mealie wants to use it
