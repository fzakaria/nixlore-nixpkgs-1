From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flatpak: adopt; modernize
Date: Fri, 21 Jun 2024 14:50:50 +0000
Message-ID: <319161.r2132824256@nixpkgs.nixlore.dev>
In-Reply-To: <319161@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161#pullrequestreview-2132824256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adopting this.

Just FYI, timezone handling is currently broken (see e.g. https://gitlab.gnome.org/GNOME/gnome-calendar/-/issues/1048). There is an [upstream patch](https://github.com/flatpak/flatpak/pull/5850) that might fix it but it is currently untested.
