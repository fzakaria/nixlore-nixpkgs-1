From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: register for unpackPhase
Date: Mon, 09 Jun 2025 15:14:54 +0000
Message-ID: <414611.c2956099568@nixpkgs.nixlore.dev>
In-Reply-To: <414611@nixpkgs.nixlore.dev>
References: <414611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414611#issuecomment-2956099568
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as unpackPhase is built to handle directories or archives which expand to directories, not so much single compressed files.
