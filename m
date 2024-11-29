From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Fri, 29 Nov 2024 18:32:03 +0000
Message-ID: <359214.c2508288650@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-2508288650
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: I'm still not completely clear on how exactly hydra releases work, but shouldn't this failing sbcl build somehow cause hydra to fail to build 24.05 entirely? Apparently nixos-24.05 has been failing to build sbcl since June 23, and somehow it's fine? How can we get alerted to this? This is a part of nixpkgs that is still kinda voodoo to me.
