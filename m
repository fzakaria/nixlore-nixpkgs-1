From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc{10,12}: fix builds on aarch64-darwin
Date: Mon, 22 Jul 2024 22:06:29 +0000
Message-ID: <329205.c2243892693@nixpkgs.nixlore.dev>
In-Reply-To: <329205@nixpkgs.nixlore.dev>
References: <329205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329205#issuecomment-2243892693
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a hash mismatch on the branch diff:
> 
> ```
>          specified: sha256-kVUHZKtYqkWIcqxHG7yAOR2B60w4KWLoxzaiFD/FWYk=
>             got:    sha256-yI1u2ZSKHpa86ucTiiKweFyGNLMNDgmiFcmyyi34fYk=
> ```

I fixed the diff URL. It’s supposed to be the branch not with the commit. As mentioned in https://github.com/NixOS/nixpkgs/pull/329205#issuecomment-2243479595, there’s a risk the branch could change. I think it’s unlikely, but I can’t think of a better approach. The patch is too large to vendor (~1 MiB).
