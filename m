From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] runitor: 1.3.0 -> 1.4.0
Date: Wed, 28 May 2025 15:02:55 +0000
Message-ID: <411562.c2916680488@nixpkgs.nixlore.dev>
In-Reply-To: <411562@nixpkgs.nixlore.dev>
References: <411562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411562#issuecomment-2916680488
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails because https://github.com/bdd/runitor/commit/affe3b713ec08e069b8defbe1ae567994873144c

go tool is a new feature not available for go1.23.8 (go version on 24.11)

so this backport isn't possible
