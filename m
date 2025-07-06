From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp: support double-wrapped packages
Date: Sun, 06 Jul 2025 14:14:51 +0000
Message-ID: <422841.c3041761244@nixpkgs.nixlore.dev>
In-Reply-To: <422841@nixpkgs.nixlore.dev>
References: <422841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422841#issuecomment-3041761244
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fair, but I don't think it should require huge update to the regex (adding `(-\d+)?` to the end should catch them I think?) and double-wrapped binaries do sometimes exist.
