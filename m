From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-genai: 1.20.0 -> 1.25.0
Date: Wed, 16 Jul 2025 16:00:30 +0000
Message-ID: <425455.c3079269573@nixpkgs.nixlore.dev>
In-Reply-To: <425455@nixpkgs.nixlore.dev>
References: <425455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425455#issuecomment-3079269573
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tenacity<9.0.0,>=8.2.3 not satisfied by version 9.1.2

You might want to add `pythonRelaxDeps = [ "tenacity" ]`.
And maybe link to the upstream issue: https://github.com/googleapis/python-genai/issues/1005
