From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Tue, 20 Aug 2024 16:40:42 +0000
Message-ID: <336069.c2299294815@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2299294815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try disabling Wayland and fallback to xwayland.

I tried the latest version from master and that didn't fix this bug.
