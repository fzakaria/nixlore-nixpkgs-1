From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 21 Jun 2024 12:21:24 +0000
Message-ID: <317737.c2182648374@nixpkgs.nixlore.dev>
In-Reply-To: <317737@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#issuecomment-2182648374
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jtojnar @lilyinstarlight I updated the PR to isolate the absolute path patch to `souploader.diff`. Please let me know if I missed anything else or need to make any other changes.

Looks good to me! We should probably open MRs for upstream review the glib and soup loader patches and at least (assuming they aren't outright accepted) link their discussions in a comment in the package

But I'm not interested in blocking this PR over that

Thank you for your work on this!
