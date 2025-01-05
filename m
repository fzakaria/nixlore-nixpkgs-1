From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Sun, 05 Jan 2025 07:24:43 +0000
Message-ID: <271473.c2571530399@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-2571530399
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like elfutils doesn't want to be installed on an aarch64-darwin system, and it is now required to build a linux kernel 😕 
Is this something that needs to be supported in upstream elfutils? Or is this a nixpkgs specific issue?
