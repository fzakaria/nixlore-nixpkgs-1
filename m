From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Thu, 02 Jan 2025 19:20:47 +0000
Message-ID: <370076.c2568256906@nixpkgs.nixlore.dev>
In-Reply-To: <370076@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#issuecomment-2568256906
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The condition for `openssl` is quite complicated IMO, could it get factorized to a single place (either a local variable, or a new `with*` option, in the latter case with assertions for incompatible options)?
