From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix local dependencies; help needed to add rquickshare
Date: Fri, 03 May 2024 19:35:04 +0000
Message-ID: <307840.c2093649960@nixpkgs.nixlore.dev>
In-Reply-To: <307840@nixpkgs.nixlore.dev>
References: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840#issuecomment-2093649960
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't worked a ton in the node ecosystem, but I vaguely remember there being a mkNpmWorkspace function or something if you want to try looking for that(though that might be my memory making that up) 
Unfortunately it looks like the node documentation isn't super great; I'd see if you can find another package that can package a dependency like this to see how it's done, because I'm sure this isn't the only one.
