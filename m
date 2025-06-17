From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: unbreak on darwin
Date: Tue, 17 Jun 2025 12:12:24 +0000
Message-ID: <417500.c2980136285@nixpkgs.nixlore.dev>
In-Reply-To: <417500@nixpkgs.nixlore.dev>
References: <417500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417500#issuecomment-2980136285
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still don't know why this is popping up.

Since 25.05,

- Default clang version on macOS hasn't changed
- nano hasn't been updated or modified
- gettext hasn't been updated

Why nano builds succeeded on 25.05?
