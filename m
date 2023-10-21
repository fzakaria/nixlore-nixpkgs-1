From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 8.7.0 -> 8.7.1
Date: Sat, 21 Oct 2023 16:23:17 +0000
Message-ID: <262467.c1773846323@nixpkgs.nixlore.dev>
In-Reply-To: <262467@nixpkgs.nixlore.dev>
References: <262467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262467#issuecomment-1773846323
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at your error message, looks like it could have something to do with language settings due to some impurities in the tests. But since ofborg is able to build it, hydra should be able to cache it and you would be able to use the cached version
