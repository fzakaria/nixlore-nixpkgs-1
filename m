From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add backward compat dir for libstdcxxClang
Date: Sun, 05 Jan 2025 21:28:52 +0000
Message-ID: <355276.c2571756356@nixpkgs.nixlore.dev>
In-Reply-To: <355276@nixpkgs.nixlore.dev>
References: <355276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355276#issuecomment-2571756356
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, although it seems to apply even on Darwin in some cases despite us not passing `-nostdlibinc` there. Maybe there should be an additional conditional for that?
