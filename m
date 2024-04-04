From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.12.13 -> 3.13.3
Date: Thu, 04 Apr 2024 10:25:15 +0000
Message-ID: <290871.r1979438802@nixpkgs.nixlore.dev>
In-Reply-To: <290871@nixpkgs.nixlore.dev>
References: <290871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290871#pullrequestreview-1979438802
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should not work because 3.13 requires Erlang 26. I hope the tests will catch this.
