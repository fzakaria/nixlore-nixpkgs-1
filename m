From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Wed, 18 Dec 2024 16:15:30 +0000
Message-ID: <363449.c2551741061@nixpkgs.nixlore.dev>
In-Reply-To: <363449@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#issuecomment-2551741061
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For flexibility, wouldn't a single attribute with an option we could flip be better?  Otherwise, we'd have to change everything that referred to the attribute all at once if we wanted to go from full to overlay.
