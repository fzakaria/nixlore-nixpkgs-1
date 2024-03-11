From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Mon, 11 Mar 2024 04:25:24 +0000
Message-ID: <291443.c1987612191@nixpkgs.nixlore.dev>
In-Reply-To: <291443@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#issuecomment-1987612191
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imadnyc can you change commit order, currently init commit is referencing `meta.maintainers` that is not declared at that commit
