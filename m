From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Mon, 26 May 2025 07:16:59 +0000
Message-ID: <410814.c2908794741@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-2908794741
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-themes-extra was not included by default in https://github.com/NixOS/nixpkgs/pull/278941 but without it some programs don't detect dark theme correctly. AFAICS, localsend (flutter) has white title bar. localsend (flutter), JabRef (java) and jami (qt) open file picker in light theme.
