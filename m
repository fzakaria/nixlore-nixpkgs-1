From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Tue, 08 Oct 2024 18:20:16 +0000
Message-ID: <336988.c2400530802@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2400530802
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try comparing the sandbox parameters with each other and make changes. Your PR is missing some parameters.
I would also like to keep the `enablePrivSep` parameter in dhcpcd. Only the `graphene-hardened` memory allocator is not supported in recent versions:
https://github.com/NixOS/nixpkgs/pull/346938
