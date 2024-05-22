From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Wed, 22 May 2024 20:22:58 +0000
Message-ID: <313774.r2072283021@nixpkgs.nixlore.dev>
In-Reply-To: <313774@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#pullrequestreview-2072283021
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may need to wrap this with BC, also seems like my patch contains some unnecessary formatting. Ultimately, should go upstream with this because expecting `/bin/bash` isn't really that nice, and we shouldn't need to patch this (maybe there are better solutions?)
