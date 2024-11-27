From: "AnthonyUtt" <AnthonyUtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Wed, 27 Nov 2024 02:23:36 +0000
Message-ID: <349053.c2502534343@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2502534343
X-GitHub-Login: AnthonyUtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: after figuring out that another host built with the same flake was not having any issues, I was able to narrow down my issue to `v4l-utils`, which I had included as an extra lib for a couple of programs (Lutris and Bottles). Removing that lib has allowed me to build my system properly again.
