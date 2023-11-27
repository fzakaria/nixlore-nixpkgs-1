From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: allow passing in anything
Date: Mon, 27 Nov 2023 17:15:57 +0000
Message-ID: <270273.c1828280567@nixpkgs.nixlore.dev>
In-Reply-To: <270273@nixpkgs.nixlore.dev>
References: <270273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270273#issuecomment-1828280567
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would make both the interface and implementation harder to change in the future, while you can already achieve the supposed goal using `overrideAttrs` at the call site.
