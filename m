From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyang: propagate pcre2 dependency
Date: Sun, 20 Apr 2025 01:49:47 +0000
Message-ID: <399217.c2816942378@nixpkgs.nixlore.dev>
In-Reply-To: <399217@nixpkgs.nixlore.dev>
References: <399217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399217#issuecomment-2816942378
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The headers are needed at build time but not at runtime, please split libyang into multiple outputs. The propagatedBuildInputs will automatically go into `dev`
