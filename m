From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Sat, 16 Mar 2024 10:33:42 +0000
Message-ID: <293826.c2001943226@nixpkgs.nixlore.dev>
In-Reply-To: <293826@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#issuecomment-2001943226
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated to version 0.5.0 and included the docker provider. However, it looks like daytona doesn't look in the patch. I might report that issue upstream so that the docker provider (and potentially others) will be correctly detected.
