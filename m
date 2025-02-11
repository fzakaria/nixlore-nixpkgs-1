From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Tue, 11 Feb 2025 21:40:12 +0000
Message-ID: <381224.c2652128673@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2652128673
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious to see if this had ever been done before in Nixpkgs and the answer seems to be yes... once.

https://github.com/NixOS/nixpkgs/pull/368081

It still seems like it's better than the status quo, but it definitely leaves me with a lot of questions. Certainly it has a much lower maintenance burden than basically building the image manually, but it also seems like it is unlikely to be synced with libguestfs very often.

An interesting problem.
