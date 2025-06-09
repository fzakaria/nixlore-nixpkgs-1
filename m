From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (filebot)(refactor)(native libmediainfo fix)
Date: Mon, 09 Jun 2025 10:00:13 +0000
Message-ID: <412423.r2909581741@nixpkgs.nixlore.dev>
In-Reply-To: <412423@nixpkgs.nixlore.dev>
References: <412423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412423#pullrequestreview-2909581741
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes itself look good to me, and seem to build as well. But I have noticed you're not following the commit conventions. If you could take a look at [the general guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), [the one specific to package commits](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions), and rebase your commits to follow those guidelines, that'd be great. :)

I'm happy to help if you encounter any problems with this.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412423`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filebot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filebot
