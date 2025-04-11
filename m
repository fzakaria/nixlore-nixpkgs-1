From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.home-assistant-chip-wheels cross: Could not run pkg-config
Date: Fri, 11 Apr 2025 07:07:57 +0000
Message-ID: <397769.c2796041929@nixpkgs.nixlore.dev>
In-Reply-To: <397769@nixpkgs.nixlore.dev>
References: <397769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397769#issuecomment-2796041929
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely the script must be patched to run `${stdenv.cc.targetPrefix}pkg-config`, and not just `pkg-config`.
