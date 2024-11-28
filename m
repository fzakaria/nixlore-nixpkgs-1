From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Ant from source
Date: Thu, 28 Nov 2024 06:22:39 +0000
Message-ID: <353512.c2505346834@nixpkgs.nixlore.dev>
In-Reply-To: <353512@nixpkgs.nixlore.dev>
References: <353512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353512#issuecomment-2505346834
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hard requirements are vendored in Ant's source code release tarball by default (so a from-source build works), but the ideal would be to build everything from scratch via Nixpkgs.
