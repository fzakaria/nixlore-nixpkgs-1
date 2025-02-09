From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nakama: init at 3.26.0
Date: Sun, 09 Feb 2025 11:42:07 +0000
Message-ID: <378552.c2646191029@nixpkgs.nixlore.dev>
In-Reply-To: <378552@nixpkgs.nixlore.dev>
References: <378552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378552#issuecomment-2646191029
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport failed because of eval error, `qxrein` does not exist on the release branch, yet. @qxrein if you care about backporting, then you'd need to backport your maintainer addition first.
