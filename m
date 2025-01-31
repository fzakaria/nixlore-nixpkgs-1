From: "cterence" <cterence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sso-util: builds on darwin
Date: Fri, 31 Jan 2025 20:31:06 +0000
Message-ID: <377979.r2587824368@nixpkgs.nixlore.dev>
In-Reply-To: <377979@nixpkgs.nixlore.dev>
References: <377979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377979#pullrequestreview-2587824368
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please reword commit to `aws-sso-util`.
I don't have any mac system to test, but wouldn't it be a good idea to just replace `++ [ "aarch64-darwin" ];` by `++ lib.platforms.darwin;` ?
