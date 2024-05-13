From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython
Date: Mon, 13 May 2024 15:51:06 +0000
Message-ID: <311390.c2108077577@nixpkgs.nixlore.dev>
In-Reply-To: <311390@nixpkgs.nixlore.dev>
References: <311390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311390#issuecomment-2108077577
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please note: This should have been included in your statement that you try to build something which throws a warning and which you tried to circumvent. 
(.e.g you had to specify `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`)

Initially it sounded as if `dnspython` was regression on darwin.
