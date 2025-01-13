From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Mon, 13 Jan 2025 21:18:43 +0000
Message-ID: <373536.c2588236474@nixpkgs.nixlore.dev>
In-Reply-To: <373536@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#issuecomment-2588236474
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I think the main issue was he wanted to replace the table of two URLs with a single URL with a conditional part and a list of hashes. Unfortunately, it doesn't quite do what we want.

I think that this is because Cursor's Download links for macOS has spaces in them, for whatever reason. Makes it really hard to find the hashes too. 

It could've been a single url, passing variables through the download link based on the OS, architecture, and version of the package which would simplify things further, but I couldn't figure out the %20's that are added in the url
