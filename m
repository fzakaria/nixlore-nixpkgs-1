From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.3.1 -> 5.3.2
Date: Thu, 24 Apr 2025 10:37:04 +0000
Message-ID: <395475.c2827148639@nixpkgs.nixlore.dev>
In-Reply-To: <395475@nixpkgs.nixlore.dev>
References: <395475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395475#issuecomment-2827148639
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the world on Darwin, as shown in the ofborg build failure. @0x4A6F perhaps a revert is in order? I won't be able to look into a fix until later.
