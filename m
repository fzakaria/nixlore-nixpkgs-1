From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: fix inconsistent theme name
Date: Wed, 03 Jul 2024 09:40:04 +0000
Message-ID: <324265.c2205582203@nixpkgs.nixlore.dev>
In-Reply-To: <324265@nixpkgs.nixlore.dev>
References: <324265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324265#issuecomment-2205582203
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't really do much there since upstream was archived, but it doesn't make sense to leave it as it is now either as `default` is [not a valid tweak](https://github.com/catppuccin/gtk/blob/23b52b5b9cde1e11c07315e79a55804d2ac77e3a/sources/build/theme.py#L11).
