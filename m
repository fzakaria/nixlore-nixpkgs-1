From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: macOS: Skip failing GPG test
Date: Fri, 28 Feb 2025 19:20:35 +0000
Message-ID: <385865.c2691384424@nixpkgs.nixlore.dev>
In-Reply-To: <385865@nixpkgs.nixlore.dev>
References: <385865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385865#issuecomment-2691384424
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `__darwinAllowLocalNetworking = true;` fix this?

It doesn't as gpg requires a daemon for the agent.
https://www.gnupg.org/documentation/manuals/gnupg/Invoking-GPG_002dAGENT.html
