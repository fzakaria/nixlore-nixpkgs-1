From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jira: fix build
Date: Tue, 11 Feb 2025 05:25:25 +0000
Message-ID: <380909.r2607712433@nixpkgs.nixlore.dev>
In-Reply-To: <380909@nixpkgs.nixlore.dev>
References: <380909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380909#pullrequestreview-2607712433
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't use `repo = pname`: https://github.com/NixOS/nixpkgs/issues/277994
Also, use `build-system` and `dependencies`.
