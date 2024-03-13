From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Wed, 13 Mar 2024 09:17:23 +0000
Message-ID: <291462.c1993892591@nixpkgs.nixlore.dev>
In-Reply-To: <291462@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#issuecomment-1993892591
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mihaimaruseac looking at the stack trace of error, it looks like when built for python 3.11 its importing numpy for 3.12

something in the dependecy tree is built for python 3.12 only
