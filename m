From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: miniflux: Setting `CERT_DOMAIN` breaks stuff
Date: Mon, 22 Apr 2024 13:16:28 +0000
Message-ID: <291532.c2069390453@nixpkgs.nixlore.dev>
In-Reply-To: <291532@nixpkgs.nixlore.dev>
References: <291532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291532#issuecomment-2069390453
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To recap, the best solution I've found so far is to not set the `CERT_DOMAIN` variable. @emilylange ping in case you have an idea of what to do next, otherwise I'm okay to close this as a "wontfix".
