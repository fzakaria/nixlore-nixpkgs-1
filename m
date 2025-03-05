From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 05 Mar 2025 15:29:20 +0000
Message-ID: <362414.c2701281388@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#issuecomment-2701281388
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description includes the following item:
> had to disable `module_deps` feature to avoid getting "... does not depend on a module exporting ..." errors on clang/macos importing intrinsics

Where does that occur within the current patch?
