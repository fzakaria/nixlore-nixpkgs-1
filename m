From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Tue, 16 Apr 2024 07:40:05 +0000
Message-ID: <300749.c2058440614@nixpkgs.nixlore.dev>
In-Reply-To: <300749@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#issuecomment-2058440614
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the ofborg error is caused by `requests_toolbelt` and `requests_oauthlib` being aliases for `requests-toolbelt` and `requests-oauthlib`. Replacing them with the real package names should fix that issue.
