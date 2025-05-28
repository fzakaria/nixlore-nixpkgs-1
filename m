From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] penpot-desktop: 0.13.1 -> 0.18.1
Date: Wed, 28 May 2025 01:55:43 +0000
Message-ID: <407337.c2914647865@nixpkgs.nixlore.dev>
In-Reply-To: <407337@nixpkgs.nixlore.dev>
References: <407337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407337#issuecomment-2914647865
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is the self-hosting optional? if so i think it is better to not wrap the entrypoint with docker, since some may prefer to use podman or not include docker in their system closure at all
