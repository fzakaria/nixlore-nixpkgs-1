From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Thu, 19 Jun 2025 20:52:50 +0000
Message-ID: <417630.c2989130192@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2989130192
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think however though it would be better if these sort of fixes are handled at the original source repository.

Which is why I proposed a PR to upstream to adopt better gradle practices. Adding the patch temporarily isn't that much of a workaround IMO. Except for that I don't really see a lot of hacks.

Maybe `__darwinAllowLocalNetworking = true;` looks a bit hacky but it's what we usually do when we use a `mitmCache` for gradle.
