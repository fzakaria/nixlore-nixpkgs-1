From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.bidict` on darwin
Date: Fri, 29 Mar 2024 18:32:22 +0000
Message-ID: <299933.c2027583727@nixpkgs.nixlore.dev>
In-Reply-To: <299933@nixpkgs.nixlore.dev>
References: <299933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299933#issuecomment-2027583727
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reproduced this and submitted a patch in https://github.com/NixOS/nixpkgs/pull/300044 that fixed it for me locally.

Thanks, I can confirm that the patch does work.
