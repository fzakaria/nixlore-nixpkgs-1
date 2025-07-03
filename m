From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexus: 3.70.1-02 -> 3.96.3-01, adopt
Date: Thu, 03 Jul 2025 13:13:25 +0000
Message-ID: <418246.c3032224182@nixpkgs.nixlore.dev>
In-Reply-To: <418246@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246#issuecomment-3032224182
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Short update from me: The update worked flawlessly in my setup!

Interesting, using the current nexus (with `services.nexus.enable = true;`) from (un)stable and then performing the upgrade broke for me (because the old default still is/was orient-DB)
