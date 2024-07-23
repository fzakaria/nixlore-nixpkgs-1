From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-base: fix compilation
Date: Tue, 23 Jul 2024 22:49:29 +0000
Message-ID: <329452.c2246434186@nixpkgs.nixlore.dev>
In-Reply-To: <329452@nixpkgs.nixlore.dev>
References: <329452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329452#issuecomment-2246434186
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unclear why "build systems" (CMakes' find_program`) pick up the host executable instead of the build executable.

This seems related to https://github.com/NixOS/nixpkgs/pull/318226; cc @paparodeo?
