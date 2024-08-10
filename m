From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tensorflow-bin: unbreak
Date: Sat, 10 Aug 2024 10:27:41 +0000
Message-ID: <333568.c2280870732@nixpkgs.nixlore.dev>
In-Reply-To: <333568@nixpkgs.nixlore.dev>
References: <333568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333568#issuecomment-2280870732
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but like most of the applications import the tensorflow.keras module. I'm having quite some issues on my pr, with the non existence of tensorflow.keras. Maybe the next fix will do it.
