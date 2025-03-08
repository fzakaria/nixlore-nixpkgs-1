From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] markdown-oxide: use fetchCargoVendor; use finalAttrs; etc
Date: Sat, 08 Mar 2025 19:58:34 +0000
Message-ID: <388100.c2708467927@nixpkgs.nixlore.dev>
In-Reply-To: <388100@nixpkgs.nixlore.dev>
References: <388100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388100#issuecomment-2708467927
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> every reference that uses it (such as in tag or changelog) updates automatically.

Only updating the tag in src doesn't make sense. The hash also needs to be updated.
