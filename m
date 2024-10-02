From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: adding xdg-desktop-portal-gtk conflicts with GNOME's implementation
Date: Wed, 02 Oct 2024 16:40:11 +0000
Message-ID: <345733.c2389124830@nixpkgs.nixlore.dev>
In-Reply-To: <345733@nixpkgs.nixlore.dev>
References: <345733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345733#issuecomment-2389124830
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a fan of `package` options in general. And if we stop disabling the duplicate portals on GNOME, there should be no need for it anyway, the conflict will just disappear.
