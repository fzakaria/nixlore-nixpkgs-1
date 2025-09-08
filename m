From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.23.1 -> 1.24.0
Date: Mon, 08 Sep 2025 18:14:12 +0000
Message-ID: <423023.c3267389357@nixpkgs.nixlore.dev>
In-Reply-To: <423023@nixpkgs.nixlore.dev>
References: <423023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423023#issuecomment-3267389357
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I completely forgot this: there was an updated patch at https://gitlab.freedesktop.org/wayland/wayland/-/merge_requests/481 (or equivalently https://github.com/wegank/nur-packages/blob/main/pkgs/by-name/ha/havoc/wayland-darwin.patch). But since upstream seems to have no intention of merging Darwin support for three years despite numerous merge requests for it, I'm inclined to abandon the port...
