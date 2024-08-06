From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access plain text/HTML email body composers in Evolution
Date: Tue, 06 Aug 2024 13:31:29 +0000
Message-ID: <291094.c2271303958@nixpkgs.nixlore.dev>
In-Reply-To: <291094@nixpkgs.nixlore.dev>
References: <291094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291094#issuecomment-2271303958
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, not fixed. Looks like some side effect of trying to bisect it made it work until I ran GC.

As a last ditch attempt I tried to log into X instead of Wayland, but it doesn't work there either.
