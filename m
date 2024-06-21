From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2023.08.06-00.28.06 -> 2024.04.22-11.50.26
Date: Fri, 21 Jun 2024 07:37:38 +0000
Message-ID: <310027.c2182182837@nixpkgs.nixlore.dev>
In-Reply-To: <310027@nixpkgs.nixlore.dev>
References: <310027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310027#issuecomment-2182182837
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `--features=clj_easy.graal_build_time.InitClojureClasses` fixed the tests, which was a nice find.
