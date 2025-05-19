From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Mon, 19 May 2025 15:00:17 +0000
Message-ID: <408710.c2891356960@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2891356960
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(BTW I don’t know how making `pkgsStatic` inaccessible from inside Nixpkgs is going to work with the very common case of adding it to `passthru.tests`, but that’s not really relevant here of course.)
