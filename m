From: "uwekamper" <uwekamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: crun-krun
Date: Sun, 24 Nov 2024 20:07:20 +0000
Message-ID: <358585.c2496206366@nixpkgs.nixlore.dev>
In-Reply-To: <358585@nixpkgs.nixlore.dev>
References: <358585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358585#issuecomment-2496206366
X-GitHub-Login: uwekamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation is confusing, there seem to be several projects named krun

- https://github.com/containers/crun - krun as a subpackage of crun, written (as far as I can see) in C <= *this is the one I want*
- https://github.com/slp/krun, forked from https://github.com/AsahiLinux/muvm, written in rust
