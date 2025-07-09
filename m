From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_18: init at 18.1.1
Date: Wed, 09 Jul 2025 09:32:39 +0000
Message-ID: <411095.c3051883472@nixpkgs.nixlore.dev>
In-Reply-To: <411095@nixpkgs.nixlore.dev>
References: <411095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411095#issuecomment-3051883472
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

teleport not being available on darwin is because of #422282 and will be fixed in #423643. Will re-run `nixpkgs-review` once that landed.
