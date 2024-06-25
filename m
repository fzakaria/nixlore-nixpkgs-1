From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: 2022-09-29 -> 2024-06-17a
Date: Tue, 25 Jun 2024 17:38:58 +0000
Message-ID: <322421.c2189587122@nixpkgs.nixlore.dev>
In-Reply-To: <322421@nixpkgs.nixlore.dev>
References: <322421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322421#issuecomment-2189587122
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure thing, @azahi, I've applied the patch as requested.

I'd like to suggest to skip individual failing tests rather than removing the test file that contains one or more failing test (see commit https://github.com/NixOS/nixpkgs/pull/322421/commits/cc2ad6e42585c1ad75193ce95ce37f7d0bdd3064). I've made it an extra commit, so it's easy to squash into the previous commit if you like the change and easy to discard the change if you disagree with it.
