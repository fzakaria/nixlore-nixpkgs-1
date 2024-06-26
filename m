From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn-365: init at 12.8.2.16969
Date: Wed, 26 Jun 2024 11:43:21 +0000
Message-ID: <318537.c2191485814@nixpkgs.nixlore.dev>
In-Reply-To: <318537@nixpkgs.nixlore.dev>
References: <318537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318537#issuecomment-2191485814
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It‘s better to add an separate package for wpsoffice-cn-365, it is too complicated to have three versions in the wps package at the same time

For me, it is fine to keep `wpsoffice-cn-365` at the same package, as most of the changes (dependencies, binary patches, etc.) are expected to be shareable as the personal variant reaches `12` version. Should not burden too much maintenance effort in foreseeable future.
