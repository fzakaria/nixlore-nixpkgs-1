From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revbank: init at 10.6.1
Date: Wed, 10 Sep 2025 22:16:33 +0000
Message-ID: <423758.c3276715420@nixpkgs.nixlore.dev>
In-Reply-To: <423758@nixpkgs.nixlore.dev>
References: <423758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423758#issuecomment-3276715420
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I had not spotted that. It appears to only trigger when Revbank starts without an initial data directory, which I had configured when testing. Let me see if I can resolve this
