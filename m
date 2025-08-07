From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Thu, 07 Aug 2025 22:59:40 +0000
Message-ID: <425191.c3166075085@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3166075085
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I'd be more concerned about that default-value-change than a change about disallowing null. Thus, I think we can either backport both or none of these. I don't think we necessarily need to split them into separate commits.

I see. The non-empty-list assertion is now enforced.

I adjusted the release note to reflect the changes. Please take a look!
