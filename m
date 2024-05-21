From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap go from source
Date: Tue, 21 May 2024 06:18:32 +0000
Message-ID: <277244.c2121832387@nixpkgs.nixlore.dev>
In-Reply-To: <277244@nixpkgs.nixlore.dev>
References: <277244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277244#issuecomment-2121832387
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zowoq just out of interest, what were the issues with gccgo on Darwin?

It has never worked:

> https://gcc.gnu.org/bugzilla/show_bug.cgi?id=46986
> Go is not supported on Darwin
> Reported: 2010-12-17
