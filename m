From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcd: init at 0.15.2
Date: Sat, 26 Apr 2025 19:26:13 +0000
Message-ID: <402071.c2832549216@nixpkgs.nixlore.dev>
In-Reply-To: <402071@nixpkgs.nixlore.dev>
References: <402071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402071#issuecomment-2832549216
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the point of packaging this? We have serve-d for D editor support. DCD isn't an LSP server... I think serve-d uses a bundled DCD internally anyway.
