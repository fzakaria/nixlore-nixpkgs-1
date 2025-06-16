From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnat
Date: Mon, 16 Jun 2025 05:26:55 +0000
Message-ID: <413309.c2975149095@nixpkgs.nixlore.dev>
In-Reply-To: <413309@nixpkgs.nixlore.dev>
References: <413309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413309#issuecomment-2975149095
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I bisected the issue to b827578a, though that's only a partial help.
