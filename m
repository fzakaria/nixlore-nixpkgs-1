From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prometheus-client: ignore tests that fail in darwin sandbox
Date: Tue, 14 Jan 2025 17:53:08 +0000
Message-ID: <370974.c2590717551@nixpkgs.nixlore.dev>
In-Reply-To: <370974@nixpkgs.nixlore.dev>
References: <370974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370974#issuecomment-2590717551
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try if `__darwinAllowLocalNetworking = true;` would fix this?

it is already set in line 29-30. [edit also must marked unresolved the previous conversation which asked the same thing]
