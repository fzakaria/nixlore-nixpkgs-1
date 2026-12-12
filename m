From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taglib: enable structuredAttrs, modernize
Date: Sat, 12 Dec 2026 09:16:28 +0000
Message-ID: <599204.c7648994931@nixpkgs.nixlore.dev>
In-Reply-To: <599204@nixpkgs.nixlore.dev>
References: <599204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599204#issuecomment-7648994931
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, fixed. I put it in `preFixup` in case https://github.com/NixOS/nixpkgs/pull/564161 ever moves forward.
I'll go through my recent PRs and check if I missed any other shebangs that were broken before.
