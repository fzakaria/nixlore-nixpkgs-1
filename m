From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Fri, 01 Aug 2025 11:28:25 +0000
Message-ID: <357480.c3144251965@nixpkgs.nixlore.dev>
In-Reply-To: <357480@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#issuecomment-3144251965
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have been running this on my machine for the last few days with GNOME and all seems well. Fixed one last remaining issue with `/etc/tuned/profiles` not being created due to a tmpfiles.d config file conflict with the package itself. I think we're good to go!

Feel free to ping me directly if there any issues

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 357480 --package nixosTests.tuned`
Commit: `3eeb7ad06ae14a2ab58399d5e9ef0c693096a474`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.tuned

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.tuned
