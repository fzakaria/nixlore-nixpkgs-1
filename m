From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] home-assistant: 2024.12.5 -> 2025.1.0
Date: Fri, 03 Jan 2025 18:12:53 +0000
Message-ID: <370625.c2569630913@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625#issuecomment-2569630913
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some components don't work due to https://github.com/NixOS/nixpkgs/pull/354635#issuecomment-2487250236. I still have no clue why `python313.pkgs.gpgme` fails to build.
