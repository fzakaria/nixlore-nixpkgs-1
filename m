From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: betterbird
Date: Mon, 02 Sep 2024 11:34:13 +0000
Message-ID: <338611.c2324522780@nixpkgs.nixlore.dev>
In-Reply-To: <338611@nixpkgs.nixlore.dev>
References: <338611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338611#issuecomment-2324522780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There the error is: 

error[E0635]: unknown feature `stdsimd`

which means we need to update betterbird to be hopefully based on a newer thunderbird version which supports a newer rust version
