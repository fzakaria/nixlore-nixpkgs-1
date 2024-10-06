From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.9.1 -> 2.0.0
Date: Sun, 06 Oct 2024 13:53:23 +0000
Message-ID: <343413.c2395449056@nixpkgs.nixlore.dev>
In-Reply-To: <343413@nixpkgs.nixlore.dev>
References: <343413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343413#issuecomment-2395449056
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Sparrow Nix package doesn't build Sparrow from source. Instead, it removes the bundled JDK and replaces it with an equivalent JDK from Nixpkgs; The Sparrow binary distrubution is built with Eclipse Temurin 22.

Because of this, a successful build of the Sparrow Nix package is no indication that the application itself will work.
