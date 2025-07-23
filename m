From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: make the `-source` suffix optional
Date: Wed, 23 Jul 2025 17:34:46 +0000
Message-ID: <333900.r3048406259@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900#pullrequestreview-3048406259
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With @sternenseemann's PR https://github.com/NixOS/nixpkgs/pull/425937 (currently in staging) this PR is no longer needed:

```nix
(srcOnly hello).overrideAttrs { name = "whatever-you-would-like"; }
```
