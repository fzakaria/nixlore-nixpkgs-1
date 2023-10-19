From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: 4.5.1 -> 4.6.0
Date: Thu, 19 Oct 2023 20:52:35 +0000
Message-ID: <261791.c1771689841@nixpkgs.nixlore.dev>
In-Reply-To: <261791@nixpkgs.nixlore.dev>
References: <261791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261791#issuecomment-1771689841
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the release that (re)moves a bunch of tools, including `raw2tiff.c` which is what the above vulnerabilities are in.

Do we have a replacement package to supply these tools to those that need them?
