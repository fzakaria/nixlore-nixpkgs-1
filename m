From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: build fails for Black version conflict (required version `24` does not match `25.1.0`)
Date: Wed, 26 Mar 2025 12:41:06 +0000
Message-ID: <392506.c2754269101@nixpkgs.nixlore.dev>
In-Reply-To: <392506@nixpkgs.nixlore.dev>
References: <392506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392506#issuecomment-2754269101
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't have to run the tests unless you're modifying the package locally, because it'll just pull from the binary cache.

If you need to modify it, you can always do `duplicity.overrideAttrs { doCheck = false; }`.
