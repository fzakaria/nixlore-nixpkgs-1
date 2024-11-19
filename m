From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: scipy (test timeout)
Date: Tue, 19 Nov 2024 21:59:20 +0000
Message-ID: <357169.c2486838342@nixpkgs.nixlore.dev>
In-Reply-To: <357169@nixpkgs.nixlore.dev>
References: <357169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357169#issuecomment-2486838342
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems upstream is aware of the issue and disabled the test: https://github.com/scipy/scipy/pull/19255#issuecomment-1778438888

Meaning it will not be an issue in scipy > 1.14.1
