From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssdp: fix cross compilation
Date: Thu, 07 Nov 2024 00:30:19 +0000
Message-ID: <354106.c2461078890@nixpkgs.nixlore.dev>
In-Reply-To: <354106@nixpkgs.nixlore.dev>
References: <354106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354106#issuecomment-2461078890
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the patch could be upstreamed. https://gitlab.gnome.org/GNOME/gssdp doesn't look too dead either. They even have a branch for 1.4, so both should be replaceable by fetchpatch.
