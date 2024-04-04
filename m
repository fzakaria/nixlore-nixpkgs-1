From: "jakubm-canva" <jakubm-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.11.1 -> 20.12.0
Date: Thu, 04 Apr 2024 00:06:47 +0000
Message-ID: <299327.c2035831309@nixpkgs.nixlore.dev>
In-Reply-To: <299327@nixpkgs.nixlore.dev>
References: <299327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299327#issuecomment-2035831309
X-GitHub-Login: jakubm-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. 

There is an important fix that makes the network connections not to fail: https://github.com/nodejs/node/pull/51045
That's pretty much all in it.
