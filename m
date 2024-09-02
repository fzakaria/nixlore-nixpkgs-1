From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gstreamer: disable Rust if unavailable
Date: Mon, 02 Sep 2024 13:53:00 +0000
Message-ID: <338999.c2324813424@nixpkgs.nixlore.dev>
In-Reply-To: <338999@nixpkgs.nixlore.dev>
References: <338999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338999#issuecomment-2324813424
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is, uh, failing because relibc downloads its own custom Rust toolchain from dropbox…
