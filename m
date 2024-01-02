From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: fix transport plugin exe name
Date: Tue, 02 Jan 2024 18:45:47 +0000
Message-ID: <276159.c1874408737@nixpkgs.nixlore.dev>
In-Reply-To: <276159@nixpkgs.nixlore.dev>
References: <276159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276159#issuecomment-1874408737
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just today I tried to create a tor bridge on a NixOS 23.11 machine and noticed the exec line has a non-existent `…/bin/obfs4proxy`. I created a backport PR by label.
