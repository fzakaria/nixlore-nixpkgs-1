From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 07:45:31 +0000
Message-ID: <323696.r2150621539@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#pullrequestreview-2150621539
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening this!

Left some comments, and it seems that only `lianad` gets built without `liana-cli` when `withGui` is `false`.
