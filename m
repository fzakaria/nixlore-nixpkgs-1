From: "ryanrasti" <ryanrasti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] go_1_21/buildGo121Module: remove
Date: Wed, 23 Oct 2024 20:05:49 +0000
Message-ID: <344622.c2433332686@nixpkgs.nixlore.dev>
In-Reply-To: <344622@nixpkgs.nixlore.dev>
References: <344622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344622#issuecomment-2433332686
X-GitHub-Login: ryanrasti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up that this PR breaks datadog-agent as re-introduces the issue in https://github.com/NixOS/nixpkgs/issues/299469
