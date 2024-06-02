From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: do not use DynamicUser
Date: Sun, 02 Jun 2024 21:07:55 +0000
Message-ID: <315697.c2144021433@nixpkgs.nixlore.dev>
In-Reply-To: <315697@nixpkgs.nixlore.dev>
References: <315697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315697#issuecomment-2144021433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with those are, that they run very often and can take a good while with lots of data. I've had that previously with gitea and that tmpfiles ran for over 5 minutes.
