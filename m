From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: fix distutils dependency
Date: Mon, 23 Dec 2024 10:07:20 +0000
Message-ID: <367357.c2559355138@nixpkgs.nixlore.dev>
In-Reply-To: <367357@nixpkgs.nixlore.dev>
References: <367357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367357#issuecomment-2559355138
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it works fine if I run the binary directly built from the PR, so I assume it's just a weird python path issue that breaks in the environment?

Yes, I suspect this, too. Works fine for me as well when build locally
