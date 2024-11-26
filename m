From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home Assistant causes issues with NGINX's zstd compression
Date: Tue, 26 Nov 2024 21:35:45 +0000
Message-ID: <359412.c2501978690@nixpkgs.nixlore.dev>
In-Reply-To: <359412@nixpkgs.nixlore.dev>
References: <359412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359412#issuecomment-2501978690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In harmonia it would be also slower to use nginx's zstd compression. Because it will not use multiple cores if you serve a single client unless you also disable http 2.
