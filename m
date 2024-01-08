From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix build with libxml2 2.12
Date: Mon, 08 Jan 2024 10:37:15 +0000
Message-ID: <279418.c1880749738@nixpkgs.nixlore.dev>
In-Reply-To: <279418@nixpkgs.nixlore.dev>
References: <279418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279418#issuecomment-1880749738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, the prerequisite is Clang 16. You can try replacing `stdenv` with `llvmPackages_16.stdenv`.
