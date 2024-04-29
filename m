From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Mon, 29 Apr 2024 21:38:55 +0000
Message-ID: <307838.c2083726886@nixpkgs.nixlore.dev>
In-Reply-To: <307838@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#issuecomment-2083726886
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `doCheck` and `dontCheck` are both supported and `dontCheck` is a "negating alias" of `doCheck`, should `doCheck` take precedence over `dontCheck` if both are present in a derivation?
