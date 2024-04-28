From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hotspot: 1.4.1 -> 1.5.0
Date: Sun, 28 Apr 2024 13:42:30 +0000
Message-ID: <306956.c2081489207@nixpkgs.nixlore.dev>
In-Reply-To: <306956@nixpkgs.nixlore.dev>
References: <306956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306956#issuecomment-2081489207
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a very annoying regression that makes it inconvenient to use the "attach to process" or "profile system" modes, which I tracked down in https://github.com/KDAB/hotspot/pull/625. I recommend waiting for the situation to be resolved upstream and then pull an appropriate patch.
