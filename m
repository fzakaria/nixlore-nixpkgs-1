From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Wed, 03 Apr 2024 13:43:51 +0000
Message-ID: <299626.c2034657145@nixpkgs.nixlore.dev>
In-Reply-To: <299626@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#issuecomment-2034657145
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/119942 and https://github.com/NixOS/nixpkgs/issues/293452 and [this tip on nix.dev](https://nix.dev/guides/best-practices#recursive-attribute-set-rec) suggest we're broadly abandoning `rec`, especially in this use case. I don't understand your rationale for recommending the other direction @thillux -- please say more.
