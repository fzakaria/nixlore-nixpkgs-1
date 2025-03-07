From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 1.2.7 -> 1.4.0
Date: Fri, 07 Mar 2025 09:11:59 +0000
Message-ID: <387599.c2705920431@nixpkgs.nixlore.dev>
In-Reply-To: <387599@nixpkgs.nixlore.dev>
References: <387599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387599#issuecomment-2705920431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the 1.4 release that is API and ABI compatible with previous 1.2.x and 1.0.x releases.

Uh, but the update still broke SDL2 build, though at least they had a trivial fix: 8efa6b714a4c
