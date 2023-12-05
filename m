From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Tue, 05 Dec 2023 22:50:53 +0000
Message-ID: <270294.c1841756255@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1841756255
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error should clarify that if you want NixOS to manage Nixpkgs, you need to use the normal NixOS entrypoint.

I agree that it's not super nice, but being nice is how you get chaos. Sometimes you have to draw a line. Boundaries are an important aspect of Nix as well. Some things that are forbidden, so that you get guarantees about something else.

If it's not a different approach to working with NixOS, then what's the point of having another entrypoint?
