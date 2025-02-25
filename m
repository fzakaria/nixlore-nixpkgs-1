From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 25 Feb 2025 09:16:59 +0000
Message-ID: <368739.c2681247707@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2681247707
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the stuff on my system is probably too heavily customised. I don't use NixOS boot logic at all etc.

I guess you could look into namespace-based application isolation, if you go far enough with it, it suddenly allows you to override all kinds of behaviours. (Bubblewrap, firejail, nsjail… I use nsjail, writing its command lines would be painful though so I generate them with code)
