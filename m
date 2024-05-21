From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Tue, 21 May 2024 14:45:33 +0000
Message-ID: <279009.c2122805017@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#issuecomment-2122805017
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL the usual reasons https://github.com/NixOS/nixpkgs/issues/9415 . I'll try NixGL sometime, thanks.

With respect to this PR, I think it's fine if non-NixOS users are unable to interactively run NixOS tests for the few tests that rely on OpenGL.
