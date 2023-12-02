From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update-python-libraries: various improvements
Date: Sat, 02 Dec 2023 23:34:06 +0000
Message-ID: <271575.c1837280490@nixpkgs.nixlore.dev>
In-Reply-To: <271575@nixpkgs.nixlore.dev>
References: <271575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271575#issuecomment-1837280490
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested for the current python-updates run.

- Does skip packages with `cargoDeps`.
- Does add changelog to commit message if available
- Was indeed quieter
