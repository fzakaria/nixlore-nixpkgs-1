From: "humaidq-tii" <humaidq-tii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: fix cross-compilation
Date: Tue, 04 Jun 2024 12:09:32 +0000
Message-ID: <316889.c2147375587@nixpkgs.nixlore.dev>
In-Reply-To: <316889@nixpkgs.nixlore.dev>
References: <316889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316889#issuecomment-2147375587
X-GitHub-Login: humaidq-tii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `wayland-scanner` as build may still fail otherwise.
https://github.com/emersion/mako/blob/v1.9.0/protocol/meson.build#L3
