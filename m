From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-{meta,signal,whatsapp}: build with goolm
Date: Tue, 27 Aug 2024 13:29:24 +0000
Message-ID: <337571.c2312568546@nixpkgs.nixlore.dev>
In-Reply-To: <337571@nixpkgs.nixlore.dev>
References: <337571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337571#issuecomment-2312568546
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should be an option for now, i.e., add it as a package argument so it's easy to override.

Do you have any preferences about what shape the option should take? Is it `withGoolm ? false`?
