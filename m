From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard-rs: init at 0.8.0-unstable-2023-11-27
Date: Thu, 11 Jan 2024 13:43:37 +0000
Message-ID: <280271.c1887190717@nixpkgs.nixlore.dev>
In-Reply-To: <280271@nixpkgs.nixlore.dev>
References: <280271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280271#issuecomment-1887190717
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `withNativeLibs` allowing you to build it with the `wayland-client` libraries. The native Rust libraries are still the default.
