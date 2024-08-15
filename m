From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: support cross compilation
Date: Thu, 15 Aug 2024 02:17:34 +0000
Message-ID: <334324.c2290373271@nixpkgs.nixlore.dev>
In-Reply-To: <334324@nixpkgs.nixlore.dev>
References: <334324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334324#issuecomment-2290373271
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think that's technically correct (?), but is enforcing that helpful?

I'd say so, as it not only makes a clear distinction that it's required at both build and runtime, but also ensures the correct package is used for either (i.e., the gtk-doc library native to the build platform doesn't end up being linked with the binary meant for the ((differing)) host platform)
