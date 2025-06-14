From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shticker-book-unwritten: 1.2.0 -> 1.3.0, shticker-book-unwritten-unwrapped: init at 1.3.0
Date: Sat, 14 Jun 2025 23:18:34 +0000
Message-ID: <392239.c2973332501@nixpkgs.nixlore.dev>
In-Reply-To: <392239@nixpkgs.nixlore.dev>
References: <392239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392239#issuecomment-2973332501
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reedrw I suggest that you make it clearer that you are adding a new package here. Both in the commits and the pr title.

`shticker-book-unwritten: 1.2.0 -> 1.3.0, shticker-book-unwritten-unwrapped: init at 1.3.0`

You should use `finalAttrs` pattern instead of `rec`
see https://nixos.org/manual/nixpkgs/stable/#tauri-hook-example-code-snippet and https://github.com/NixOS/nixpkgs/pull/119942
