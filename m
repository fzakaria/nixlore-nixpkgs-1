From: "auyer" <auyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init 0.8.2
Date: Sun, 09 Jun 2024 17:24:13 +0000
Message-ID: <300714.c2156707543@nixpkgs.nixlore.dev>
In-Reply-To: <300714@nixpkgs.nixlore.dev>
References: <300714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300714#issuecomment-2156707543
X-GitHub-Login: auyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi ! Thanks for the interest publishing this!
I just made a new release ([v0.8.2](https://github.com/auyer/Protonup-rs/releases/tag/v0.8.2)) of Protonup-rs.

Another contributor helped me figure out a way improve the release process. **It is now more reproducible**, as the entire build process happens from the Tag (before this, I had to release the Lib and update the Dependencies file).

Now, the tag can be used here as well, and it will work with `cargo fetch --frozen` to get the exact dependencies specified in the Lockfile.

Thanks!
