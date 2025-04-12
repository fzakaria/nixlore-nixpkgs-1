From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.httpx: unset SSL_CERT_FILE in hook
Date: Sat, 12 Apr 2025 11:44:15 +0000
Message-ID: <395400.c2798798778@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400#issuecomment-2798798778
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping, I believe https://github.com/NixOS/nixpkgs/pull/345322 is the right fix instead of this. SSL_CERT_FILE [can be set by the user](https://github.com/NixOS/nixpkgs/pull/303307), and if it is then it _should_ be respected, as this is important for https proxies to work.
