From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-player: init at unstable-2024-03-13
Date: Thu, 24 Oct 2024 17:48:07 +0000
Message-ID: <350710.c2435976705@nixpkgs.nixlore.dev>
In-Reply-To: <350710@nixpkgs.nixlore.dev>
References: <350710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350710#issuecomment-2435976705
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You keep on removing the trailing newline. The trailing newline is a requirement of nixfmt (and of [unix in general](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_206)).
