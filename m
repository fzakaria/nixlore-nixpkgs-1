From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granian: init at 1.5.2
Date: Sat, 07 Sep 2024 11:12:05 +0000
Message-ID: <337746.c2335154943@nixpkgs.nixlore.dev>
In-Reply-To: <337746@nixpkgs.nixlore.dev>
References: <337746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337746#issuecomment-2335154943
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for the conditional; `libiconv` is `null` on platforms that don’t need it.
