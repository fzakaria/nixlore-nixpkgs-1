From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 03:21:47 +0000
Message-ID: <330066.c2253728424@nixpkgs.nixlore.dev>
In-Reply-To: <330066@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#issuecomment-2253728424
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will an empty maintainer list `mantainers = with lib.mantainers; []` tigger a warning CI? We might want to filter this one if it causes problem

Yes, it's unused with. But I want it to report this error because we don't really need that `with`. Also, it will not throw new errors for files that already contain errors before editing.
