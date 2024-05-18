From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Sat, 18 May 2024 11:07:41 +0000
Message-ID: <312231.c2118781366@nixpkgs.nixlore.dev>
In-Reply-To: <312231@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#issuecomment-2118781366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was a necessary evil to make `php.buildComposerWithPlugin`

How would one go about using multiple plug-ins?

> This PR doesn't update the `vendorHash`, it's just some refactoring and cleaning.

Do you mean the updating is not necessary, or that you did not bother with it?
