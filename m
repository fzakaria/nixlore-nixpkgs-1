From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.cmake
Date: Wed, 03 Apr 2024 23:19:39 +0000
Message-ID: <271428.c2035796554@nixpkgs.nixlore.dev>
In-Reply-To: <271428@nixpkgs.nixlore.dev>
References: <271428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271428#issuecomment-2035796554
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, cmake itself does not require to be built statically in order to coordinate static builds.

However, I tried to trace `pkgsStatic.cmake` to no avail
