From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edgedb: 4.1.1 -> 5.1.0
Date: Tue, 07 May 2024 08:17:14 +0000
Message-ID: <309768.c2097718161@nixpkgs.nixlore.dev>
In-Reply-To: <309768@nixpkgs.nixlore.dev>
References: <309768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309768#issuecomment-2097718161
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while release notes don't include words such as "breaking changes"

there is 


> The CLI will first check to see if your schema will migrate cleanly to EdgeDB 5.0. If the upgrade check finds any problems, it will report them back to you.

currently all branches are in 

> Restrict all breaking changes with the exception of desktop environments

I would recommend to wait until 24.05 is released
