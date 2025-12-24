From: "themiserymaker" <themiserymaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Wed, 24 Dec 2025 11:06:58 +0000
Message-ID: <365156.c3689494668@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-3689494668
X-GitHub-Login: themiserymaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can report the same behaviour on NixOS wayland. First launch needs X11 and any subsequent launch works without setting the env var. However, I'd still recommend making the fix declarative.
