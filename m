From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: support "all" for extraLocales
Date: Sat, 03 May 2025 07:18:05 +0000
Message-ID: <403567.c2848480603@nixpkgs.nixlore.dev>
In-Reply-To: <403567@nixpkgs.nixlore.dev>
References: <403567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403567#issuecomment-2848480603
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `supportedLocales = "all"` was never supported before or after this PR. With `supportedLocales`, you need to pass a list containing at least one `"all"`.
