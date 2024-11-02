From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: set default_both_libraries for meson in makeStaticLibrary
Date: Sat, 02 Nov 2024 13:12:40 +0000
Message-ID: <352934.c2452986403@nixpkgs.nixlore.dev>
In-Reply-To: <352934@nixpkgs.nixlore.dev>
References: <352934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352934#issuecomment-2452986403
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you put the description of the change in the commit message, not just the PR body? An example fixed package would be great too.

I ran into the problem while testing static compilation for https://github.com/NixOS/nixpkgs/pull/352913, but since it depends on systemd it is kind of hard to test on staging.
