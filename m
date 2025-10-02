From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 15:25:22 +0000
Message-ID: <421125.c3361796061@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3361796061
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 'affected' is an array, so you can mark both as 'affected'

Adding an entry for each cpanid in the CVE to the `affected` array, and mapping the relevant version ranges, could be a workaround for this, but it would create false negatives for unfixed (i.e. without an upper version bound) vulnerabilities in future authorized releases by new maintainers for example.

I think the CPANSec CNA and the pURL maintainers needs to discuss this issue in a bit more detail to figure out how to deal with this. (Cc: @giterlizzi)
