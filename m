From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt6: build QtPdf module, remove unused feature flags
Date: Tue, 08 Apr 2025 15:00:11 +0000
Message-ID: <397111.c2786746548@nixpkgs.nixlore.dev>
In-Reply-To: <397111@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111#issuecomment-2786746548
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be open to dropping all of the conditionals really. And PyQt is kind of not used by much anymore, so I don't know if we need all of those modules.
