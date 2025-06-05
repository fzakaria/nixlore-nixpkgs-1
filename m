From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.1.8 -> 7.1.10
Date: Thu, 05 Jun 2025 12:02:10 +0000
Message-ID: <414106.c2943913638@nixpkgs.nixlore.dev>
In-Reply-To: <414106@nixpkgs.nixlore.dev>
References: <414106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414106#issuecomment-2943913638
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be best to throw an error or report a warning on evaluation if those two options are enabled? Or do we leave it as-is? Either way, it's outside of the scope of this PR...

I would consider this out of scope as well. A warning is probably warranted though.
