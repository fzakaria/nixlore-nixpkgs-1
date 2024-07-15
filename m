From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qpdf: split outputs; modernize
Date: Mon, 15 Jul 2024 20:16:04 +0000
Message-ID: <326390.c2229323148@nixpkgs.nixlore.dev>
In-Reply-To: <326390@nixpkgs.nixlore.dev>
References: <326390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326390#issuecomment-2229323148
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note how the out output is an empty directory, and the _IMPORT_PREFIX is pointing to it... Perhaps the .dev output should be removed, and then the out output will include the cmake, pkgconfig files etc, and the cmake files will use the correct prefix.

Thanks for catching this! I've built a few packages with this change as well and all seems good :)
