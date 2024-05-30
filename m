From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: search for fonts in NixOS-specific paths
Date: Thu, 30 May 2024 01:02:44 +0000
Message-ID: <315048.c2138487189@nixpkgs.nixlore.dev>
In-Reply-To: <315048@nixpkgs.nixlore.dev>
References: <315048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315048#issuecomment-2138487189
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/119433. `/run/current-system/sw/share/X11/fonts` exists only when you enable `fonts.fontDir`.
