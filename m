From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.js2py: remove
Date: Fri, 18 Oct 2024 15:15:54 +0000
Message-ID: <349550.r2378402838@nixpkgs.nixlore.dev>
In-Reply-To: <349550@nixpkgs.nixlore.dev>
References: <349550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349550#pullrequestreview-2378402838
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for tackling this!

The comment/`passthru` stuff in `pyjsparser` should be cleaned up. Maybe there’s a subset of tests we can run without `js2py`?
