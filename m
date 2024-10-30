From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Wed, 30 Oct 2024 06:30:21 +0000
Message-ID: <352287.c2445977068@nixpkgs.nixlore.dev>
In-Reply-To: <352287@nixpkgs.nixlore.dev>
References: <352287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352287#issuecomment-2445977068
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platform comment is confusing, hope some maintainer can clarify:
```
cpp is required for building workerd
```
cpp is available on all platforms...
```
non-linux platforms may experience errors
on certain subcommands due to this issue.
```
What errors? Which subcommands?
