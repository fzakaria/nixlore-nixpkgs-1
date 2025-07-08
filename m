From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.growPartition: fix unit crashing for encrypted devices
Date: Tue, 08 Jul 2025 19:37:15 +0000
Message-ID: <398635.c3050095994@nixpkgs.nixlore.dev>
In-Reply-To: <398635@nixpkgs.nixlore.dev>
References: <398635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398635#issuecomment-3050095994
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could consider adding an assertion instead that throws an error at eval time saying this is not supported
