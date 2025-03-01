From: "mjmaurer" <mjmaurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add playwright version
Date: Sat, 01 Mar 2025 20:23:35 +0000
Message-ID: <354796.c2692400682@nixpkgs.nixlore.dev>
In-Reply-To: <354796@nixpkgs.nixlore.dev>
References: <354796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354796#issuecomment-2692400682
X-GitHub-Login: mjmaurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@softinio as far as I can tell, aider [just uses playwright](https://aider.chat/docs/install/optional.html#enable-playwright) for the `/web` command, which is what my change addresses.

It looks like there's a separate issue for the browser changes: https://github.com/NixOS/nixpkgs/issues/367141
