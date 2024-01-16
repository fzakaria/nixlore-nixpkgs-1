From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: don't include gnome-themes-extra by default
Date: Tue, 16 Jan 2024 12:07:15 +0000
Message-ID: <278941.c1893614044@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941#issuecomment-1893614044
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some programs don't use dark theme if this package is not installed, e.g. Libreoffice and the file picker of JabRef.
