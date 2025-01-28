From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbusmenu-gtk2: Build error Pango.PC appears to be empty
Date: Tue, 28 Jan 2025 20:05:39 +0000
Message-ID: <377615.c2619952758@nixpkgs.nixlore.dev>
In-Reply-To: <377615@nixpkgs.nixlore.dev>
References: <377615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377615#issuecomment-2619952758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to reproduce on your 4aa3656, nor on nixos-unstable (852ff1d9e153d8875a83602e03fdef8a63f0ecf8). Are you sure that your pango package is not corrupted? What is in `/nix/store/jjy8ayg5g5jcfxr7h2s74pbyh58v8f2b-pango-1.55.5-dev/lib/pkgconfig/pango.pc`? Try [verifying the store path](https://nix.dev/manual/nix/2.24/command-ref/nix-store/repair-path).
