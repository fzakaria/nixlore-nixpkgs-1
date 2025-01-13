From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wger
Date: Mon, 13 Jan 2025 14:19:48 +0000
Message-ID: <357565.c2587230988@nixpkgs.nixlore.dev>
In-Reply-To: <357565@nixpkgs.nixlore.dev>
References: <357565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357565#issuecomment-2587230988
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest issue is that when running it in not DEBUG mode, serving static/media doesn't work without nginx.

Could you maybe simply add a `configureNginx` option to the module? I mean, if it's necessary, it's necessary, right? 🤷🏼‍♀️ 😄
