From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: mark as broken on darwin
Date: Sun, 20 Apr 2025 21:40:49 +0000
Message-ID: <399467.c2817350861@nixpkgs.nixlore.dev>
In-Reply-To: <399467@nixpkgs.nixlore.dev>
References: <399467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399467#issuecomment-2817350861
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `font_test` was the one that the original `pygame` was segfaulting on. Sounds to me like `pygame-ce` has both that issue _and_ the `surface_test` double-free one.

Yes exactly.
