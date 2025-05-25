From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtheora: 1.1.1 -> 1.2.0
Date: Sun, 25 May 2025 11:36:28 +0000
Message-ID: <401928.c2907772966@nixpkgs.nixlore.dev>
In-Reply-To: <401928@nixpkgs.nixlore.dev>
References: <401928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401928#issuecomment-2907772966
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog is a bit inaccurate:

> Bumped minor SONAME versions as oc_comment_unpack() implementation changed.

In fact the major version of each library was bumped. Though this is usually only an issue for binary packages (e.g. `animeko`).
