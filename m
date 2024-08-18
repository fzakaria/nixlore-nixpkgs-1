From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-7_0: init at 7.0.14
Date: Sun, 18 Aug 2024 20:44:46 +0000
Message-ID: <335665.c2295384753@nixpkgs.nixlore.dev>
In-Reply-To: <335665@nixpkgs.nixlore.dev>
References: <335665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335665#issuecomment-2295384753
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s not something the project has consensus for at present, see https://github.com/NixOS/nixpkgs/issues/83884 (my personal opinion at https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-2241222950; SSPL is an especially egregious licence and I would personally consider it much less safe for us than many other `unfreeRedistributable` licences).

External projects are of course welcome to take that risk themselves and provide their own build and cache infrastructure (https://github.com/numtide/nixpkgs-unfree used to do this).
