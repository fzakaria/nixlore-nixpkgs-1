From: "pfzetto" <pfzetto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv improper escaped -rpath in NIX_LDFLAGS causes linking failure in flake devShell
Date: Mon, 07 Oct 2024 06:40:39 +0000
Message-ID: <324108.c2396029988@nixpkgs.nixlore.dev>
In-Reply-To: <324108@nixpkgs.nixlore.dev>
References: <324108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324108#issuecomment-2396029988
X-GitHub-Login: pfzetto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you ever able to come up with a workaround? I'm trying to use a devshell in a remotely mounted directory that has commas in the name (based on how GNOME mounts the files).

Not really. I've worked around it by creating a bind-mount to a good path. A hardlink would propably also work.
