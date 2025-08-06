From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: open-webui functions do not work if they require any deps outside of what the core app provides
Date: Wed, 06 Aug 2025 20:18:54 +0000
Message-ID: <422030.c3161477063@nixpkgs.nixlore.dev>
In-Reply-To: <422030@nixpkgs.nixlore.dev>
References: <422030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422030#issuecomment-3161477063
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhhh. It's parsing the comment header as YAML and passing any package listed through pip. Missed that. Gotcha, thanks :3
