From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stub-ld does not throw `ENOENT` like missing ld.so
Date: Fri, 27 Sep 2024 20:26:36 +0000
Message-ID: <344080.c2380001429@nixpkgs.nixlore.dev>
In-Reply-To: <344080@nixpkgs.nixlore.dev>
References: <344080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344080#issuecomment-2380001429
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to simply throw ENOENT ourselves and just have it bubble up to the caller of execve?

A bit of a hack for sure but should get us close enough in theory.
