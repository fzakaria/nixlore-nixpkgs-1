From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2.p37 -> 5.3p0
Date: Fri, 08 Aug 2025 07:02:59 +0000
Message-ID: <422619.c3166792871@nixpkgs.nixlore.dev>
In-Reply-To: <422619@nixpkgs.nixlore.dev>
References: <422619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422619#issuecomment-3166792871
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a really weird regression which seems related to the bash bump:
- https://github.com/NixOS/nixpkgs/issues/431934

The issue appears with bash 5.3 and goes away if I override the package builder with bash 5.2. Sorry for the noise if it turns out to be unrelated...
