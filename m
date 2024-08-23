From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.apricot-select: drop nose dependency
Date: Fri, 23 Aug 2024 22:15:43 +0000
Message-ID: <336133.c2307875709@nixpkgs.nixlore.dev>
In-Reply-To: <336133@nixpkgs.nixlore.dev>
References: <336133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336133#issuecomment-2307875709
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on ofborg the tests hang and time out

yes that why there is a `doCheck = false;`
