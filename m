From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picolisp: fix darwin build
Date: Thu, 27 Feb 2025 03:24:14 +0000
Message-ID: <385459.c2686756937@nixpkgs.nixlore.dev>
In-Reply-To: <385459@nixpkgs.nixlore.dev>
References: <385459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385459#issuecomment-2686756937
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops - missed `nixfmt`-ing it. Fixing it now… **Edit**: Done.

There are still a few references to `/usr` in the final build, but I don't know enough yet to feel confident trying to fix those.
