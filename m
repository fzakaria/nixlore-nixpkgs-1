From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: don't include gnome-themes-extra by default
Date: Sun, 21 Jan 2024 00:00:11 +0000
Message-ID: <278941.c1902447633@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941#issuecomment-1902447633
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding LibreOffice, it supports the proper FDO colors-cheme standard: https://github.com/LibreOffice/core/blob/06aea80b0482c03e8f0a5f735d3a31ec816a07fe/vcl/unx/gtk3/gtkframe.cxx#L1349 I can confirm that it works here, at least with `libreoffice-fresh`.
