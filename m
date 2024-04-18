From: "ekisu" <ekisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: add `openssl_1_1` dependency
Date: Thu, 18 Apr 2024 22:07:56 +0000
Message-ID: <304581.c2065410207@nixpkgs.nixlore.dev>
In-Reply-To: <304581@nixpkgs.nixlore.dev>
References: <304581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304581#issuecomment-2065410207
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa If that's an option, I'd be down for that; although I think the intention is to have no dependencies on `openssl_1_1` at all (even if behind a flag)

The only thing that bothers me a bit about adding a flag is that it would make the package "broken" by default, and only fully functional after enabling it
