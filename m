From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwmenu: remove unnecessary buildInputs
Date: Tue, 10 Jun 2025 16:23:46 +0000
Message-ID: <415620.c2959913808@nixpkgs.nixlore.dev>
In-Reply-To: <415620@nixpkgs.nixlore.dev>
References: <415620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415620#issuecomment-2959913808
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it's using `iwdrs` crate, which connects to iwd through dbus, but using `zbus` crate, a standalone rust implementation of dbus client. Fine.
