From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno tabs show unnecessary scrollbar on Darwin systems making the UI to look bad
Date: Wed, 03 Jul 2024 19:20:17 +0000
Message-ID: <324176.c2207025704@nixpkgs.nixlore.dev>
In-Reply-To: <324176@nixpkgs.nixlore.dev>
References: <324176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324176#issuecomment-2207025704
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of this issue: mismatched electron versions. We are building with electron_30, upstream is building with electron_24 (which is EOL). The latest electron where this issue wasn't introduced yet is 28, but it is also EOL.
