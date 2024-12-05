From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: add conditional cmake flag for cudaSupport
Date: Thu, 05 Dec 2024 05:19:23 +0000
Message-ID: <356596.c2519188733@nixpkgs.nixlore.dev>
In-Reply-To: <356596@nixpkgs.nixlore.dev>
References: <356596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356596#issuecomment-2519188733
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman All good! I'm thinking this change should be backported to 24.11 since the issue could also possibly affect stable users (I use unstable but I'd imagine the issue also being present for those who use cuda on stable)
