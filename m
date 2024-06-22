From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11 Pantheon Crashes with SegmentationFault
Date: Sat, 22 Jun 2024 04:51:09 +0000
Message-ID: <321554.c2183792462@nixpkgs.nixlore.dev>
In-Reply-To: <321554@nixpkgs.nixlore.dev>
References: <321554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321554#issuecomment-2183792462
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Command Line: /run/current-system/sw/bin/io.elementary.wingpanel`

Wingpanel is really just a panel, I don't think the wingpanel crash can be the direct reason to the original issue. Please check if you can see other coredumps, and please do try NixOS 24.05
