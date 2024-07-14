From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: refactor to use ophcrack
Date: Sun, 14 Jul 2024 07:30:51 +0000
Message-ID: <327030.c2227226029@nixpkgs.nixlore.dev>
In-Reply-To: <327030@nixpkgs.nixlore.dev>
References: <327030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327030#issuecomment-2227226029
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tochiaha can you change order of commits, otherwise ophcrack-cli is trying to access non existing attribute, which would break during something like git bisect
