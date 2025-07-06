From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sun, 06 Jul 2025 15:02:49 +0000
Message-ID: <411635.c3041914002@nixpkgs.nixlore.dev>
In-Reply-To: <411635@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#issuecomment-3041914002
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was a missing build-time dependency on `xcbuild`. That should get it building on `x86_64-darwin` again, I think.
