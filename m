From: "tmayoff" <tmayoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: depthai-core
Date: Thu, 30 May 2024 14:25:17 +0000
Message-ID: <292618.c2139684799@nixpkgs.nixlore.dev>
In-Reply-To: <292618@nixpkgs.nixlore.dev>
References: <292618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292618#issuecomment-2139684799
X-GitHub-Login: tmayoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did start working on this, going through many of the same issues. Currently the issue is building with spdlog and fmt, I couldn't find the right versions. I'll try again with the versions you mentioned. 

This is the [repo](https://github.com/tmayoff/nix-depthai-core) I've been working on, it's currently a mess but once it builds and is usable I can clean it all up
