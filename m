From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Tue, 31 Dec 2024 11:23:40 +0000
Message-ID: <338610.c2566364919@nixpkgs.nixlore.dev>
In-Reply-To: <338610@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#issuecomment-2566364919
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a quick `preCheck = "export HOME=$(mktemp -d)";` would work
