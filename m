From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Fri, 02 Feb 2024 20:32:02 +0000
Message-ID: <285888.c1924655559@nixpkgs.nixlore.dev>
In-Reply-To: <285888@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1924655559
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way the split-package setup was handled meant that it needed to be renamed every update, OfBorg interpreted this as a new package and it tripped the new test for `pkgs/by-name`. It seemed to me the best way to handle this was just to move ONLYOFFICE over to the new scheme. I think I did it correctly?
