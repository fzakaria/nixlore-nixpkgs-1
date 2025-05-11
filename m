From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: Undeclared dependency on the cacert package
Date: Sun, 11 May 2025 13:53:01 +0000
Message-ID: <406157.c2869869252@nixpkgs.nixlore.dev>
In-Reply-To: <406157@nixpkgs.nixlore.dev>
References: <406157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406157#issuecomment-2869869252
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is actually an issue. CA certificates don't exist inside the sandbox, so you need to add them manually or disable the sandbox. This is unrelated to `git`, and seems to be working as intended.
