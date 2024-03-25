From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use docker in nix-build
Date: Mon, 25 Mar 2024 09:00:06 +0000
Message-ID: <298427.c2017507184@nixpkgs.nixlore.dev>
In-Reply-To: <298427@nixpkgs.nixlore.dev>
References: <298427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298427#issuecomment-2017507184
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a service inside a derivation, I've never seen that yet.

I don't think this is how this is supposed to be done. I also don't think you should use that docker image as `src`.

To be honest, I don't have the solution, but I'm sure that the approach is wrong here.
