From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnum4: 1.4.19 -> 1.4.20 (take 2)
Date: Sun, 22 Jun 2025 08:37:06 +0000
Message-ID: <417460.c2994045982@nixpkgs.nixlore.dev>
In-Reply-To: <417460@nixpkgs.nixlore.dev>
References: <417460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417460#issuecomment-2994045982
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke musl. I'm proposing fixing the underlying issue rather than disabling the error in https://github.com/NixOS/nixpkgs/pull/418934.
