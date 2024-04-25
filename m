From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.ostree: fix build
Date: Thu, 25 Apr 2024 07:50:50 +0000
Message-ID: <306727.r2021790566@nixpkgs.nixlore.dev>
In-Reply-To: <306727@nixpkgs.nixlore.dev>
References: <306727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306727#pullrequestreview-2021790566
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great that they made it so easily revertable. Sounds good to me to do this revert since upstream indeed recommends it and AFAICT it's not supposed to be a (significant) change in behaviour. But it's also kind of flying over my head, so...

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
