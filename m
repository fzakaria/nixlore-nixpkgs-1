From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Mon, 02 Jun 2025 18:10:58 +0000
Message-ID: <399266.c2931877516@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-2931877516
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [RFC 0052](https://github.com/NixOS/rfcs/blob/c655bdaab40f7a467f75dbb5af4325d991874e44/rfcs/0052-dynamic-ids.md) recommends using `DynamicUser` where possible

Again as I said in https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2110360231 the RFC disallows NixOS services in nixpkgs allocating static IDs, ~~it does not say anything about `DynamicUser`~~ nvm just saw the note at the bottom.
