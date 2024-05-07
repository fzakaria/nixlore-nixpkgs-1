From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.3 -> 2.40.1
Date: Tue, 07 May 2024 11:51:10 +0000
Message-ID: <309805.c2098222616@nixpkgs.nixlore.dev>
In-Reply-To: <309805@nixpkgs.nixlore.dev>
References: <309805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309805#issuecomment-2098222616
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the `liblastlog2` and `pam_lastlog2` dependency on `sqlite` always necessary or only for with `pamSupport`?

If I'm reading correctly, it's possible to build liblastlog2 without building pam_lastlog2.  We could add an option to disable it, but I don't know how to decide whether that's worth it.
