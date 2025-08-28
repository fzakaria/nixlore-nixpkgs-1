From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Thu, 28 Aug 2025 20:39:04 +0000
Message-ID: <365156.c3234873168@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-3234873168
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can attest to what the folks above said.

If you run it once in x11 mode, subsequent boots work in wayland.
But first boot never works in wayland.

The real question is- whether it's an upstream issue, or a nixOS specific issue; that is quite an interesting question.
