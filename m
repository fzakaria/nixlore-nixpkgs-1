From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sh hx` fails
Date: Mon, 15 Apr 2024 11:35:06 +0000
Message-ID: <304186.c2056613385@nixpkgs.nixlore.dev>
In-Reply-To: <304186@nixpkgs.nixlore.dev>
References: <304186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304186#issuecomment-2056613385
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helix is wrapped, so the actual `hx` command is a shell script wrapper, which should, technically, still work.
