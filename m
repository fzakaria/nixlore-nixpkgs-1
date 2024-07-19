From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefly-iii-setup fails with incorrect cipher or incorrect key length
Date: Fri, 19 Jul 2024 12:51:26 +0000
Message-ID: <328395.c2239068147@nixpkgs.nixlore.dev>
In-Reply-To: <328395@nixpkgs.nixlore.dev>
References: <328395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328395#issuecomment-2239068147
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that since the file is read at runtime and not at eval time that wouldn't work. However we can put in a runtime check, that's not too difficult. I'll put it in the next update whenever that happens.

Also, not a stupid issue at all. :)
