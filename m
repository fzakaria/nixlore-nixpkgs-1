From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flatpak: adopt; modernize
Date: Fri, 21 Jun 2024 21:53:30 +0000
Message-ID: <319161.c2183512369@nixpkgs.nixlore.dev>
In-Reply-To: <319161@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161#issuecomment-2183512369
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just FYI, timezone handling is currently broken (see e.g. https://gitlab.gnome.org/GNOME/gnome-calendar/-/issues/1048). There is an https://github.com/flatpak/flatpak/pull/5850 that might fix it but it is currently untested.

thanks for the heads up, i hadn't heard about this before. i'll try testing the patch out myself and add it in a follow up PR
