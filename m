From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: adding xdg-desktop-portal-gtk conflicts with GNOME's implementation
Date: Wed, 02 Oct 2024 15:11:03 +0000
Message-ID: <345733.c2388929115@nixpkgs.nixlore.dev>
In-Reply-To: <345733@nixpkgs.nixlore.dev>
References: <345733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345733#issuecomment-2388929115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be fine to just enable all the portals in x-d-p-gtk unconditionally, now that the portal selection is configurable.
