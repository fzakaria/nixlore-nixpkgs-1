From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Fri, 18 Jul 2025 22:06:47 +0000
Message-ID: <419149.r3034911690@nixpkgs.nixlore.dev>
In-Reply-To: <419149@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#pullrequestreview-3034911690
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It would be useful to check for the old syntax (maybe using `grep -q` in the `preStart` script) and error out. But only if you have time.

Otherwise, the changes looks good and the tests are ok.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
