From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Sun, 23 Feb 2025 20:03:23 +0000
Message-ID: <379542.c2677088054@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-2677088054
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dtc` will need a fix for it's test suite: https://github.com/dgibson/dtc/commit/ce1d8588880aecd7af264e422a16a8b33617cef7. Proposed it's inclusion against `staging` as:
- https://github.com/NixOS/nixpkgs/pull/390474
