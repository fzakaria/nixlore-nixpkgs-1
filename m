From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Thu, 15 Jan 2026 20:08:36 +0000
Message-ID: <384689.c3756661692@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#issuecomment-3756661692
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to remove this ages ago since it is detrimental on GNOME but never gotten around to finding if it does not break other WMs. Enabling `waylandFrontend` in `gnome.nix` might be a good compromise, even though that might break other WMs if the system contains them as well.

Alternately, we might be able to use `user-environment-generators` but not sure if that works well on NixOS.
