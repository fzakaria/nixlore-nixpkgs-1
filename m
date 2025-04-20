From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pygame-ce
Date: Sun, 20 Apr 2025 19:58:23 +0000
Message-ID: <400378.c2817316534@nixpkgs.nixlore.dev>
In-Reply-To: <400378@nixpkgs.nixlore.dev>
References: <400378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400378#issuecomment-2817316534
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage …I may have just told you the wrong thing. I thought it was having the same problem, since it was getting a segfault during the tests. However, according to Hydra, `pygame-ce` is failing that way on _every_ platform right now. So I'm no longer sure it's the same thing. Sorry for the confusion.
