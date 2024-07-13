From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docs (aarch64-darwin, sandbox issue)
Date: Sat, 13 Jul 2024 03:56:14 +0000
Message-ID: <326380.c2226758914@nixpkgs.nixlore.dev>
In-Reply-To: <326380@nixpkgs.nixlore.dev>
References: <326380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326380#issuecomment-2226758914
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think so; 2.19.6 is one of the fixed versions, and on broken ones sandbox builds just won’t start at all. Not sure what is going on here, though, since `/tmp` is writeable in the sandbox, for better or worse.
