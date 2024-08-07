From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial-builders: add missing passthru argument
Date: Wed, 07 Aug 2024 20:19:49 +0000
Message-ID: <320973.c2274278991@nixpkgs.nixlore.dev>
In-Reply-To: <320973@nixpkgs.nixlore.dev>
References: <320973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320973#issuecomment-2274278991
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@9999years That's a good question. For uniformity's sake, all constructors should accept meta and pass-thru as arguments. I updated the code to also take derivationArgs into account.

@infinisil oops, fixed!
