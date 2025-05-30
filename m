From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Fri, 30 May 2025 08:39:35 +0000
Message-ID: <346922.c2921630041@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-2921630041
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

022 is not so much about hardening as it is about public and private systems.

022 is from a time where individual computers were much more of a communal resource, and if you made a file in a publicly accessible place, you probably wanted others to be able to read it too, by default. Given the way in which the vast majority of people use computers has changed so dramatically, I’d say that behavior is only likely to cause overly lax permissions nowadays.
