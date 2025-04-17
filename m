From: "liqili" <liqili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Thu, 17 Apr 2025 02:16:39 +0000
Message-ID: <271473.c2811558169@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-2811558169
X-GitHub-Login: liqili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In macos there is no way to add the libelf package and elfutils package doesn't support for macos as well. I always got the following error then I have to use docker again.
fatal error: 'elf.h' file not found
