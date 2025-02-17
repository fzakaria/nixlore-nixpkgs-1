From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailwindcss: make v4 default, move tailwindcss_3 to by-name
Date: Mon, 17 Feb 2025 19:45:34 +0000
Message-ID: <382685.c2663960597@nixpkgs.nixlore.dev>
In-Reply-To: <382685@nixpkgs.nixlore.dev>
References: <382685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382685#issuecomment-2663960597
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will probably break most packages which currently use `tailwindcss` as an input, since v3 and v4 are not automatically compatible. They may build fine, but the resulting css can be incompatible with the framework in use.

Coincidentally, I've already found two packages which broke (one of my personal ones based on leptos and firezone-gui-client which is based on tauri)
