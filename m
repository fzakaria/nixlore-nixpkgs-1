From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Sat, 24 May 2025 00:35:41 +0000
Message-ID: <400408.c2906108949@nixpkgs.nixlore.dev>
In-Reply-To: <400408@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408#issuecomment-2906108949
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hold on, no I know what the failures are - a new version of debian-devscripts has landed that has a new flag I need to add, `--nobranchprotection`..
