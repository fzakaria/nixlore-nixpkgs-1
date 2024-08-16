From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Fri, 16 Aug 2024 08:38:25 +0000
Message-ID: <326678.c2293086697@nixpkgs.nixlore.dev>
In-Reply-To: <326678@nixpkgs.nixlore.dev>
References: <326678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326678#issuecomment-2293086697
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this in a VM as well. I can only choose between dark and light. Is this intentional? Do we have to override/pass the variants manually and rebuild the system to get another theme?

By default yes because it is the default behavior of the upstream. If a user wants more variants, it must specify them according to the attributes specified in the .nix file.
