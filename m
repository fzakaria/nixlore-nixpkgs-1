From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] qemu: 8.2.6 -> 8.2.7
Date: Sun, 10 Nov 2024 10:20:15 +0000
Message-ID: <351100.c2466674814@nixpkgs.nixlore.dev>
In-Reply-To: <351100@nixpkgs.nixlore.dev>
References: <351100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351100#issuecomment-2466674814
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I'm not sure checking org access in CI like this is really the right thing to do?  It means that if somebody leaves the org, CI starts failing on every unrelated PR.
