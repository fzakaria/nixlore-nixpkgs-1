From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-lemonlime: init at 0.3.5
Date: Fri, 26 Jul 2024 11:41:04 +0000
Message-ID: <329904.c2252581931@nixpkgs.nixlore.dev>
In-Reply-To: <329904@nixpkgs.nixlore.dev>
References: <329904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329904#issuecomment-2252581931
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I means we provide the compiler path to lemonlime in some ways that user won't worry about the diffrent compiler path.

We use `bubblewrap` or we just patch lemonlime and allow it reading compiler path from environment value.
