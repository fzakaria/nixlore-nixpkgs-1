From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-utils on aarch64-apple-darwin
Date: Tue, 13 Feb 2024 07:21:01 +0000
Message-ID: <288468.c1940562291@nixpkgs.nixlore.dev>
In-Reply-To: <288468@nixpkgs.nixlore.dev>
References: <288468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288468#issuecomment-1940562291
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you using xdg-utils on Darwin? It's not really designed to work there.
