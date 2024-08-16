From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Fri, 16 Aug 2024 05:09:27 +0000
Message-ID: <334274.c2292818216@nixpkgs.nixlore.dev>
In-Reply-To: <334274@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#issuecomment-2292818216
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the eval, and the hash for the aarch64 image. The `*-darwin` CI builds seem stuck, and I'm not sure why they're running at all as I only specified `*-linux` platforms.

Anyway, should be about ready.
