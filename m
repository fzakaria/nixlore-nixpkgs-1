From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 11 Feb 2024 13:56:21 +0000
Message-ID: <274052.c1937761794@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-1937761794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember again why I like passing things via environment variables, where possible. It keeps the command line lean and offers a key/value style passing method, that we don't need to escape.

Can you implement that upstream? Then we can stick with the proper (broken) escaping, which gets more useful, once you also expose `services.draupnir.extraArgs`, where users can append arbitrary things to the command line, as needed.
