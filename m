From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] penpot-desktop: 0.13.1 -> 0.18.1
Date: Wed, 28 May 2025 10:35:41 +0000
Message-ID: <407337.c2915827313@nixpkgs.nixlore.dev>
In-Reply-To: <407337@nixpkgs.nixlore.dev>
References: <407337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407337#issuecomment-2915827313
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if docker is optional and the program is able to detect when docker is not available in the path and notify the user of this in a way they can act on, then I think it is better to simply not add it to the PATH. This will also benefit non-nixos (i.e. fhs) users
