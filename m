From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Mon, 28 Apr 2025 09:14:47 +0000
Message-ID: <378105.r2798630819@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#pullrequestreview-2798630819
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the failures on darwin are caused by the sandbox. You could try to set `__darwinAllowLocalNetworking = true;` or disable the failing tests on darwin if that is not enough.

Also please split this PR into two separate commits:

1. maintainers: add anstylian
2. leo-lang: init at 2.5.0
