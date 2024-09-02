From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: 1.1.0 -> 1.2.0-rc2
Date: Mon, 02 Sep 2024 17:06:10 +0000
Message-ID: <339035.c2325112202@nixpkgs.nixlore.dev>
In-Reply-To: <339035@nixpkgs.nixlore.dev>
References: <339035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339035#issuecomment-2325112202
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed the upstream changes between [1.1.0 and 1.2.0-rc2](https://github.com/z4yx/pam_rssh/compare/v1.1.0...v1.2.0-rc2) and can confirm that they consist of:

- Update of Rust dependencies,
- replacement of the `geteuid()` and `getegid()` protoypes dropped from `openssl-sys`, and
- introduction of PAM item substitution.

The package update looks fine as well.
