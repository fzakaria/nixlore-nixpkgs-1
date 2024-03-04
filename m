From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dropbear (pkgsStatic)
Date: Mon, 04 Mar 2024 14:30:20 +0000
Message-ID: <292147.c1976709185@nixpkgs.nixlore.dev>
In-Reply-To: <292147@nixpkgs.nixlore.dev>
References: <292147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292147#issuecomment-1976709185
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading the log correctly, this fails already when building the glibc dependency, doesn't it?

---

After some experimentation, I came up with the changes in #293263
