From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: Adding sparse protocol
Date: Tue, 16 Apr 2024 19:12:31 +0000
Message-ID: <304583.r2004410848@nixpkgs.nixlore.dev>
In-Reply-To: <304583@nixpkgs.nixlore.dev>
References: <304583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304583#pullrequestreview-2004410848
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, this looks good, thank you so much! I haven't been keeping up with the progress of the sparse registry -- I had thought that it wouldn't actually change the lock file, but looks like I'm wrong there.

Could you add a small test for it? See `pkgs/build-support/rust/test/import-cargo-lock`. My first instinct would be to just add it to `basic`, but depending on how things work with lockfile generation, might be best just to add a new test.

> Commit message should be updated to follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).

Beat me to it, thanks! +1, please do this.
