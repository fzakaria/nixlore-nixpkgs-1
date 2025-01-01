From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pigg
Date: Wed, 01 Jan 2025 12:10:31 +0000
Message-ID: <332740.c2566982298@nixpkgs.nixlore.dev>
In-Reply-To: <332740@nixpkgs.nixlore.dev>
References: <332740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332740#issuecomment-2566982298
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, it’s trying to set a ~lock~file containing metadata adjacent to its binary at runtime, to ensure only one instance can run at a time.

I’m really not sure why it would want to store this ~lock~file next to the binary, but it will need to be patched for NixOS.

The comment implies it wants a global lock across users, but I don’t know of a system where all users share the same bin directory and have write access to it.
