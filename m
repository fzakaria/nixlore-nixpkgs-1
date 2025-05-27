From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: simplify src attribute inheritance
Date: Tue, 27 May 2025 07:37:48 +0000
Message-ID: <409614.c2911488428@nixpkgs.nixlore.dev>
In-Reply-To: <409614@nixpkgs.nixlore.dev>
References: <409614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409614#issuecomment-2911488428
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has the same issue as https://github.com/NixOS/nixpkgs/pull/404702#issuecomment-2861798821
If `src` is a derivation or a path, how exactly are we supposed to set `meta` or `passthru` there ??
