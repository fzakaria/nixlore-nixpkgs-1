From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi-screenshot: awk: command not found
Date: Tue, 10 Sep 2024 12:34:58 +0000
Message-ID: <340898.c2340602745@nixpkgs.nixlore.dev>
In-Reply-To: <340898@nixpkgs.nixlore.dev>
References: <340898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340898#issuecomment-2340602745
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On second thoughts, this might actually be a bug in ffcast, which is maintained by @sikmir

Yes, ffacst expects awk available in PATH. I'll fix it.
