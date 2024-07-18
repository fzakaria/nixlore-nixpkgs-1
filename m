From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] nixos/tsm-client: Fix multi-value dsm.sys options
Date: Thu, 18 Jul 2024 14:04:50 +0000
Message-ID: <328031.c2236625231@nixpkgs.nixlore.dev>
In-Reply-To: <328031@nixpkgs.nixlore.dev>
References: <328031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328031#issuecomment-2236625231
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/blob/d95b1060ca298c62f56de90d0bf755c4c6b48e0a/nixos/README.md#module-updates

##### Reviewed points

- [x] changes are backward compatible
- [ ] ~~removed options are declared with `mkRemovedOptionModule`~~
- [ ] ~~changes that are not backward compatible are documented in release notes~~
- [x] module tests succeed on `x86-64`
- [x] options types are appropriate
- [x] options description is set
- [x] options example is provided
- [ ] ~~documentation affected by the changes is updated~~

##### Possible improvements

(none)

##### Comments

Tested again, this time with NixOS 24.05 (stable).  I can confirm: After applying the pull request at hand, values with a list, `true` and `null` all yield what is expected.

I approve this pull request and recommend it to be merged.

(Note: I'm the maintainer of the `tsm-client` module)
