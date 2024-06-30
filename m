From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Sun, 30 Jun 2024 14:02:55 +0000
Message-ID: <310466.c2198573739@nixpkgs.nixlore.dev>
In-Reply-To: <310466@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#issuecomment-2198573739
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think openjfx15 should be in all-packages, as it is deprecated and its only use (openjdk16) isn't even in all-packages itself. After this conversation, I do think the alias should be removed, but I don't think openjfx should be re-added to all-packages.
