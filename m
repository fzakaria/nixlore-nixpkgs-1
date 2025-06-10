From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Tue, 10 Jun 2025 02:13:42 +0000
Message-ID: <413627.c2957488056@nixpkgs.nixlore.dev>
In-Reply-To: <413627@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627#issuecomment-2957488056
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking a lot better.

Please note that in the future we could technically switch the *protocol* of the module to be a *listOf* the enum, since the wrapper would support multiple protocols, in case a user is shared for ssh and ssh-ng for whatever reason.
Not contained here though since a) this might be backported and changing options would break that, and b) fixing the issue is higher prio than adding the functionality (especially since I haven't heard anyone ask for that functionality anyway).
