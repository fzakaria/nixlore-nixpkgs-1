From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Sat, 20 Apr 2024 02:02:05 +0000
Message-ID: <290684.c2067512068@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2067512068
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If something is trying to reference `libSystem.B.dylib` in nixpkgs, it’s probably broken. It's not built, and the syscall interface isn’t stable between kernel versions, so it probably wouldn’t work if it were.
