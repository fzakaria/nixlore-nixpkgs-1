From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cnijfilter_2_80 cause local compilation of gcc13
Date: Sun, 08 Jun 2025 21:28:03 +0000
Message-ID: <414958.c2954284075@nixpkgs.nixlore.dev>
In-Reply-To: <414958@nixpkgs.nixlore.dev>
References: <414958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414958#issuecomment-2954284075
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thanks for the report.  Do you have any explanation why that overlay gets a cache git for gcc 13 but there's a cache miss without it?

Only thing I could dig up was #376924, but no mention there of having to build GCC locally.
