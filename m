From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notmuch2: add missing runtime dependency cffi
Date: Mon, 30 Oct 2023 11:25:55 +0000
Message-ID: <263561.c1784986928@nixpkgs.nixlore.dev>
In-Reply-To: <263561@nixpkgs.nixlore.dev>
References: <263561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263561#issuecomment-1784986928
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks that indeed fixes it. Maybe you could set `python3 -c 'from notmuch2 import Database'` as a checkPhase (with `runHook preCheck`) ?
