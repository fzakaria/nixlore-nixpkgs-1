From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: don't strip upstream binaries
Date: Sat, 25 Jan 2025 14:06:12 +0000
Message-ID: <376353.c2613976928@nixpkgs.nixlore.dev>
In-Reply-To: <376353@nixpkgs.nixlore.dev>
References: <376353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376353#issuecomment-2613976928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand it's for stripping the debug and similar symbols that are normally not needed, to reduce the default size of the packages. The debug symbols can be huge.

Yeah that's what I understood but I thought that the pre-built binaries probably don't contain any debug symbols by default.

Anyways, this looks good. Builds on my machine.
