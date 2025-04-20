From: "elementc" <elementc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat: `Source locally installed gems is ignoring because it is missing extensions`
Date: Sun, 20 Apr 2025 20:50:33 +0000
Message-ID: <400243.c2817335107@nixpkgs.nixlore.dev>
In-Reply-To: <400243@nixpkgs.nixlore.dev>
References: <400243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400243#issuecomment-2817335107
X-GitHub-Login: elementc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reproed myself this morning. noting that, until resolved, the complaints can be squashed by redirecting stderr to /dev/null within one's scripts.
