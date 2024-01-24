From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.linien-common: fix build by using rpyc4
Date: Wed, 24 Jan 2024 12:47:29 +0000
Message-ID: <283482.c1908058041@nixpkgs.nixlore.dev>
In-Reply-To: <283482@nixpkgs.nixlore.dev>
References: <283482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283482#issuecomment-1908058041
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report :) I disabled rpyc4 for python versions >=3.12.
