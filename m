From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indent: skip tests that can fail due to upstream bug 64751
Date: Tue, 17 Oct 2023 05:29:10 +0000
Message-ID: <261462.c1765694758@nixpkgs.nixlore.dev>
In-Reply-To: <261462@nixpkgs.nixlore.dev>
References: <261462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261462#issuecomment-1765694758
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged fast, so we "lost" only about 3k succeeding builds.  `indent` is a huge rebuild on darwin.
