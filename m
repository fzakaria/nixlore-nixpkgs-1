From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhino: 1.7R2 -> 1.7.15, various improvements
Date: Sat, 30 Nov 2024 23:16:03 +0000
Message-ID: <353254.c2509473783@nixpkgs.nixlore.dev>
In-Reply-To: <353254@nixpkgs.nixlore.dev>
References: <353254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353254#issuecomment-2509473783
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently blocked. We need `rhino-all` for LibreOffice, but that hasn't been released yet. I've [asked nicely](https://github.com/mozilla/rhino/discussions/1742) for upstream to release a new version.

The patch that introduces rhino-all is part of a monolithic patch that conflicts with the current release, making it difficult to simply include it in `patches`.
