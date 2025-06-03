From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.curl-cffi: 0.7.4 -> 0.10.0
Date: Tue, 03 Jun 2025 05:33:23 +0000
Message-ID: <395466.c2933517155@nixpkgs.nixlore.dev>
In-Reply-To: <395466@nixpkgs.nixlore.dev>
References: <395466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395466#issuecomment-2933517155
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda: Merging this PR may have some unintended consequences. Note that updating curl-cffi without updating curl-impersonate-chrome [leads to breakage](https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-2867675472).

Also, note that curl-cffi v0.10.0 is outdated (v0.11.1 was released three weeks ago).
