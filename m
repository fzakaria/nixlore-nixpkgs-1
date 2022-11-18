From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy `stdenv.mkDerivation`
Date: Fri, 18 Nov 2022 10:44:47 +0000
Message-ID: <295044.c1988794985@nixpkgs.nixlore.dev>
In-Reply-To: <295044@nixpkgs.nixlore.dev>
References: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044#issuecomment-1988794985
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "it does not change the hash with existing implementations"

This is not the case yet, as it depends on the fate of https://github.com/NixOS/nixpkgs/pull/201131

> "after we close this issue we will ensure that empty/default args will no longer change the hash"

I would say yes, but I don't think this issue is well categorized, as a modular `mkDerivation` is quite breaking, has a lot of contact area with NixOS/nixpkgs#295039 and doesn't necessarily require `stdenv` changes like some of the other suggestions here. I think these broad issues are somewhat suitable for gathering requirements and ideas, but not necessarily as a project management tool.
