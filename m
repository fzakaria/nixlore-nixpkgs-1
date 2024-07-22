From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc{10,12}: fix builds on aarch64-darwin
Date: Mon, 22 Jul 2024 17:49:46 +0000
Message-ID: <329205.c2243498586@nixpkgs.nixlore.dev>
In-Reply-To: <329205@nixpkgs.nixlore.dev>
References: <329205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329205#issuecomment-2243498586
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a hash mismatch on the branch diff:

```
         specified: sha256-kVUHZKtYqkWIcqxHG7yAOR2B60w4KWLoxzaiFD/FWYk=
            got:    sha256-yI1u2ZSKHpa86ucTiiKweFyGNLMNDgmiFcmyyi34fYk=
```
