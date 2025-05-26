From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: add missing dependency
Date: Mon, 26 May 2025 02:44:02 +0000
Message-ID: <410919.r2867098453@nixpkgs.nixlore.dev>
In-Reply-To: <410919@nixpkgs.nixlore.dev>
References: <410919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410919#pullrequestreview-2867098453
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm. Appears to be in the same vain as https://github.com/NixOS/nixpkgs/pull/395499. I don't *think* this should adversely affect Wayland users, but I could be mistaken?

Nitpick: Could you separate the build fix and adding yourself to maintainers into two separate commits, to make rollbacks easier in case something goes wrong or this dependency becomes unnecessary in the future?

Reviewed-by: tomodachi94 <tomodachi94@users.noreply.github.com>
