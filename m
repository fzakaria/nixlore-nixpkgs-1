From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Thu, 30 Jan 2025 19:31:15 +0000
Message-ID: <368739.c2625396184@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2625396184
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it tries to change the DB, and CoW strikes. I think bus error is about talking to the daemon via the socket when the daemon operation on the other end fails.

Does balance fail too? What `btrfs fi df` say? 

But yeah my `/nix` never goes below 120GiB, I am the wrong person to impress with sudden growth to 27 GiB.
