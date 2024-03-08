From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: init at 2023_11_10
Date: Fri, 08 Mar 2024 21:43:51 +0000
Message-ID: <265409.c1986462112@nixpkgs.nixlore.dev>
In-Reply-To: <265409@nixpkgs.nixlore.dev>
References: <265409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265409#issuecomment-1986462112
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

What is the current status of this PR?
I've experimented it with podman 5 (RC5) as podman 5 seems to be using pasta as the default network provider (see previous discourse reference).
It seems to work so far but needs additional testing.
The result of `pasta --version` seems rather strange also.
