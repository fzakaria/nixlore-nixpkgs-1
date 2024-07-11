From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.3.0 -> 1.3.2
Date: Thu, 11 Jul 2024 18:28:13 +0000
Message-ID: <326341.c2223619779@nixpkgs.nixlore.dev>
In-Reply-To: <326341@nixpkgs.nixlore.dev>
References: <326341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326341#issuecomment-2223619779
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or maybe you're saying I don't need to amend the commit at all, but just take this advice (of including the release link and changelog/compare link in the commit body) for future PRs only, but not this PR?

Yes, you need to alter the commit. This advice is based on the guidelines:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

The release is also the changelog (most times). Anyway, the point is adding the URL there. If you do that, that's fine.

I'm sorry for calling the comparison `changelog`, it should have been `diff`. Now I see the issue. The important part is having the two links. You could just link them also.
