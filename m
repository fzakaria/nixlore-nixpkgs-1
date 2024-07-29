From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Typst preview
Date: Mon, 29 Jul 2024 09:17:40 +0000
Message-ID: <330827.c2255419599@nixpkgs.nixlore.dev>
In-Reply-To: <330827@nixpkgs.nixlore.dev>
References: <330827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330827#issuecomment-2255419599
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some tools/ecosystem which haven't migrated yet to tinymist, typst preview is still functional, and tinymist isn't a drop-in replacement for typst-preview, so I think it would make sense to keep it around for some time still. Since Typst is relatively new, the ecosystem is moving fast, and removing "obsolete" tools from the repo as soon as there is a better alternative means breaking people's workflow very often.
