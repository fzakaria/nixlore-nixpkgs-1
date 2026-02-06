From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Fri, 06 Feb 2026 14:39:00 +0000
Message-ID: <369215.c3860831780@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-3860831780
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going to re-export all builtins, might as well simplify to `builtins // lib`.

I don't really see a point in trying to hide impure builtins. If users don't want impure functions, they should enable pure eval and will get an eval error if they try to use any.
