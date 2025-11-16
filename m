From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diagon: init at 1.1.158
Date: Sun, 16 Nov 2025 12:56:11 +0000
Message-ID: <297736.c3538724056@nixpkgs.nixlore.dev>
In-Reply-To: <297736@nixpkgs.nixlore.dev>
References: <297736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297736#issuecomment-3538724056
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @sikmir - do you have any idea why the source hash is different for you than for me? I have tested the build on another machine and it agrees with the hash that's in the commit here.
> 
> Thanks.

Why we need `deepClone = true;`?
