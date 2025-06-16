From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: reference to installed site packgaes by default
Date: Mon, 16 Jun 2025 07:06:27 +0000
Message-ID: <417079.r2930863851@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079#pullrequestreview-2930863851
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty good. I'm not sure though how is hiding `-m pytest` necessary, or how is it related. Also, have you checked whether this fixes the issue on some packages that currently e.g do a `cd $out` in `preCheck`?
