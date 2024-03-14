From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-ptrace: 0.9.8 -> 0.9.9
Date: Thu, 14 Mar 2024 01:34:46 +0000
Message-ID: <295742.r1935493313@nixpkgs.nixlore.dev>
In-Reply-To: <295742@nixpkgs.nixlore.dev>
References: <295742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295742#pullrequestreview-1935493313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`six` is no longer needed.

`meta.changelog = "https://github.com/vstinner/python-ptrace/blob/${version}/doc/changelog.rst"` would be nice.
