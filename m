From: "scotttrinh" <scotttrinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.3.0 -> 1.3.2
Date: Thu, 11 Jul 2024 18:03:46 +0000
Message-ID: <326341.c2223559946@nixpkgs.nixlore.dev>
In-Reply-To: <326341@nixpkgs.nixlore.dev>
References: <326341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326341#issuecomment-2223559946
X-GitHub-Login: scotttrinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Simple, nothing fancy, no extra anything. Unless you need to mention something done to package. Take as reference the package and not upstream.
>
> (The reason I mention this is that you follow this in your subsequent PRs.)

I'm still a little bit confused at the ask here. Should I amend my commit thusly:

```
gleam: 1.3.0 -> 1.3.2

Release: https://github.com/gleam-lang/gleam/releases/tag/v1.3.2
Changelog: https://github.com/gleam-lang/gleam/compare/v1.3.0...v1.3.2
```

And not the mention the actual changelog, but just link to the comparison between the previous version and this update?

Or maybe you're saying I don't need to amend the commit at all, but just take this advice (of including the release link and changelog/compare link in the commit body) for future PRs only, but not this PR?
