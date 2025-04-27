From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codeberg-pages: init
Date: Sun, 27 Apr 2025 02:16:29 +0000
Message-ID: <395725.c2832902564@nixpkgs.nixlore.dev>
In-Reply-To: <395725@nixpkgs.nixlore.dev>
References: <395725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395725#issuecomment-2832902564
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @teutat3s, I've addressed your comments.

That should be enough to get codeberg pages going, but I'm (still) a little stuck adding the tests; codeberg pages refuses to connect to a forgejo instance inside my test setup, and the errors are quite crypting. We *could* try to get this merged without tests, but I don't see that happening. Nor is it a good idea.
