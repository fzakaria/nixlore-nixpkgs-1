From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `mldonkey-gui`
Date: Sat, 11 Jan 2025 00:59:56 +0000
Message-ID: <323422.c2584970737@nixpkgs.nixlore.dev>
In-Reply-To: <323422@nixpkgs.nixlore.dev>
References: <323422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323422#issuecomment-2584970737
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI is currently only buildable when `lablgtk2-rsvg` is located in `$(ocamlc -where)/lablgtk2` (which actually needs to be writable) and is known not to work with opam. I guess we'd better wait for the next release then...
