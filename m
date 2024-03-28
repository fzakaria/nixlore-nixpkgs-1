From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Thu, 28 Mar 2024 06:13:33 +0000
Message-ID: <296361.c2024474674@nixpkgs.nixlore.dev>
In-Reply-To: <296361@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#issuecomment-2024474674
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @leona-ya , @SuperSandro2000 . I've added a module test and reworked some options. Looks like `WorkingDirectory` does not work with `DynamicUser`. Its still preferable to have the dynamic user, but if you think user-customizable user and group values are better, we can go with that.
