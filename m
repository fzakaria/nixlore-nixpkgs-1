From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.apprise: 1.8.0 -> 1.8.1
Date: Sun, 28 Jul 2024 22:16:09 +0000
Message-ID: <330332.c2254667564@nixpkgs.nixlore.dev>
In-Reply-To: <330332@nixpkgs.nixlore.dev>
References: <330332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330332#issuecomment-2254667564
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @gmile! I was able to find the same error on my machine after a few rebuilds, and it looks like Hydra was as well. The above PR should fix this up

> P.S.: not sure where else to report it

Nixpkgs uses issues to report build failures. You can select it from the templates [here](https://github.com/NixOS/nixpkgs/issues/new/choose)
