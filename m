From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error during update: Failed to parse /etc/machine-info: Permission denied
Date: Wed, 21 Aug 2024 12:26:48 +0000
Message-ID: <301406.c2301929995@nixpkgs.nixlore.dev>
In-Reply-To: <301406@nixpkgs.nixlore.dev>
References: <301406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301406#issuecomment-2301929995
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered something similar.  I think https://github.com/systemd/systemd/pull/34063 is the fix.
