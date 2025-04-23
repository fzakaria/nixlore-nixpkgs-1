From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Wed, 23 Apr 2025 13:48:53 +0000
Message-ID: <398156.c2824373059@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2824373059
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we just add `fixDarwinDylibDuplicateLcRpaths` to the Emacs build too for now and worry about the patch later?
