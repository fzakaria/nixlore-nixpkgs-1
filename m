From: "pilif" <pilif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.blackfire: add darwin support for PHP 8.4
Date: Thu, 03 Jul 2025 08:24:46 +0000
Message-ID: <421482.c3031350429@nixpkgs.nixlore.dev>
In-Reply-To: <421482@nixpkgs.nixlore.dev>
References: <421482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421482#issuecomment-3031350429
X-GitHub-Login: pilif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I was assuming the package name referred to by the guidelines was the `pname`.

In this case I was even more confused because there's no `phpExtensions.blackfire` package. only specific ones for the specific php versions, so using the internal name felt even more appropriate.

I have now fixed the commit message.
