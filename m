From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix build with musl libc
Date: Fri, 12 Jan 2024 22:33:38 +0000
Message-ID: <263147.c1890068499@nixpkgs.nixlore.dev>
In-Reply-To: <263147@nixpkgs.nixlore.dev>
References: <263147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263147#issuecomment-1890068499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NACK, I think we ought to keep the `-Werror`.

Why though? Werror is a flag meant for developers and keeping it, will continue to add churn like this one. Usually you are focused on removing churn.
