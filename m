From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Secure admin API
Date: Tue, 11 Mar 2025 18:57:21 +0000
Message-ID: <389016.c2715412468@nixpkgs.nixlore.dev>
In-Reply-To: <389016@nixpkgs.nixlore.dev>
References: <389016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389016#issuecomment-2715412468
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

then defaulting it to localhost:2019?

and add an assertion on admin != "off" && enableReload
