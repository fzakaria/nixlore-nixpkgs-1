From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: mark as broken on darwin
Date: Sun, 20 Apr 2025 19:53:50 +0000
Message-ID: <399467.c2817315320@nixpkgs.nixlore.dev>
In-Reply-To: <399467@nixpkgs.nixlore.dev>
References: <399467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399467#issuecomment-2817315320
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…I may have just told you the wrong thing. I thought it was having the same problem, since it was getting a segfault during the tests. However, according to Hydra, `pygame-ce` is failing that way on _every_ platform right now. So I'm no longer sure it's the same thing. Sorry for the confusion.
