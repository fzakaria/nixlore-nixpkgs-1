From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Add arm-embedded-nano
Date: Wed, 26 Mar 2025 18:07:43 +0000
Message-ID: <392204.c2755355210@nixpkgs.nixlore.dev>
In-Reply-To: <392204@nixpkgs.nixlore.dev>
References: <392204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392204#issuecomment-2755355210
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using newlib-nano those symbols are not defined, and are meant to be user-defined (or not defined at all). The use case is generally something like defining them to output to a serial port when building a program for a microcontroller. So that is expected.
