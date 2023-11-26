From: "JCWasmx86" <JCWasmx86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Sun, 26 Nov 2023 05:41:32 +0000
Message-ID: <269042.c1826594930@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-1826594930
X-GitHub-Login: JCWasmx86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Author of Swift-MesonLSP; not using nix) here. Thanks a lot for your efforts. It seems you are missing a few optional runtime dependencies (While they are optional, not having them removes a few features):

- curl or wget: For downloading file wraps/patches at runtime
- git: For downloading git wraps
- hg: For mercurial wraps
- svn: For svn wraps
- muon: For formatting support (https://muon.build/)
- GNU patch: For applying patches
