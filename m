From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Mon, 17 Mar 2025 22:03:24 +0000
Message-ID: <385730.c2731035555@nixpkgs.nixlore.dev>
In-Reply-To: <385730@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#issuecomment-2731035555
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's only the `with lib;` in the `meta` block. I would keep it with `with lib.maintainers;` though, that seems to be a common pattern.
The `updateScript` looks good! This should make subsequent updates easier.
