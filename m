From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python311Packages.llama-index-readers-file: 0.1.7 -> 0.1.12"
Date: Tue, 26 Mar 2024 08:04:53 +0000
Message-ID: <299051.r1959590648@nixpkgs.nixlore.dev>
In-Reply-To: <299051@nixpkgs.nixlore.dev>
References: <299051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299051#pullrequestreview-1959590648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sure, we can revert the change to `pymupdf`. But as this is the issue then the revert should be limited to [0325eb7](https://github.com/NixOS/nixpkgs/pull/298992/commits/0325eb70a99d02700d976b4fcbe8d5c30a3bd345) and not #298992.

Also, it should be done right before #298783 is merged otherwise `pymupdf` will again to fail to build.
