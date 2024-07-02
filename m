From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2024-06-04 -> 0-unstable-2024-06-08
Date: Tue, 02 Jul 2024 11:49:10 +0000
Message-ID: <318747.c2202958263@nixpkgs.nixlore.dev>
In-Reply-To: <318747@nixpkgs.nixlore.dev>
References: <318747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318747#issuecomment-2202958263
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you set `programs.ladybird.enable = true`?

No, I am running it from the results dir of a `nixpkgs-review`. It seems I need to set `config.fonts.fontDir.enable = true;`. I'll re-test with that enabled.
