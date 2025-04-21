From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyang: propagate pcre2 dependency
Date: Mon, 21 Apr 2025 13:27:50 +0000
Message-ID: <399217.c2818409954@nixpkgs.nixlore.dev>
In-Reply-To: <399217@nixpkgs.nixlore.dev>
References: <399217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399217#issuecomment-2818409954
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The headers are needed at build time but not at runtime, please split libyang into multiple outputs. The propagatedBuildInputs will automatically go into `dev`

Are you saying that I should modify the `libyang` package to have a separate output just for the collected header files from `libyang` and `pcre2` that a required to link against `libyang`?
