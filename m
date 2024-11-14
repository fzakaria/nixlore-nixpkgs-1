From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: fix quoting of m4_fatal
Date: Thu, 14 Nov 2024 18:20:22 +0000
Message-ID: <355948.c2477118418@nixpkgs.nixlore.dev>
In-Reply-To: <355948@nixpkgs.nixlore.dev>
References: <355948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355948#issuecomment-2477118418
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, that was because I started with an override using `fetchpatch`, and changed it to `fetchurl` + explicit `name` here.  Only the name would have differed.  Fixed.
