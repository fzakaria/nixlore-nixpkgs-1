From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unl0kr does not work if plymouth is enabled
Date: Sun, 08 Dec 2024 10:44:52 +0000
Message-ID: <291935.c2525584998@nixpkgs.nixlore.dev>
In-Reply-To: <291935@nixpkgs.nixlore.dev>
References: <291935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291935#issuecomment-2525584998
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at the source, unl0kr is definetely designed to **NOT** run along with plymouth: https://gitlab.postmarketos.org/postmarketOS/buffybox/-/blob/master/unl0kr/unl0kr-agent.service.in
