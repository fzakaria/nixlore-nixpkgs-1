From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_fltk_1.3.8_=E2=86=92_1.4.0-1?=
Date: Wed, 20 Nov 2024 04:09:18 +0000
Message-ID: <357462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357462
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating this issue because I want to do some work to improve the FLTK situation. Now that FLTK 1.4 is out, I think improvements to the FLTK derivation are long overdue:

- There are too many options in my opinion. We should try to simplify it. Most options should be removed, and whether or not to build a shared library should default to being controlled by whether or not the stdenv is static.
- Most of the build inputs are propagated, but only some of them actually should be. This should be rectified.
- The release version of FLTK 1.4 has incompatible configuration options: the 1.4 derivation can no longer share the same common derivation code easily. I think the best thing to do here would be to make an entirely new derivation and get rid of the FLTK 1.3 derivation.

And probably more things not listed here.

## Package Information

- Package name: fltk
- Latest released version: 1.4.0-1
- Current version on the unstable channel: 1.3.8
- Current version on the stable/release channel: 1.3.8

## Checklist

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

--

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357462
