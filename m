From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-collabora: init at 24.04.5-4
Date: Thu, 25 Jul 2024 11:33:23 +0000
Message-ID: <329525.c2250111444@nixpkgs.nixlore.dev>
In-Reply-To: <329525@nixpkgs.nixlore.dev>
References: <329525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329525#issuecomment-2250111444
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing it, @trofi. It is intended not to have these files for libreoffice-collabora, but I've missed that they were still being referred to in `passthru.srcs`.

Fixup PR: #329877.
