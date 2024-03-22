From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Fri, 22 Mar 2024 20:56:22 +0000
Message-ID: <283878.c2015895672@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-2015895672
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, looks like agpl was just removed: https://github.com/NixOS/nixpkgs/commit/82b45bf4547f4d705663e4d2593ac78e24a5d094

Looks like this should be `agpl3Only`: https://github.com/gildas-lormeau/single-file-cli/blob/master/LICENSE
