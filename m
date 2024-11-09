From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/hooks/aws-c-common: init
Date: Sat, 09 Nov 2024 23:22:49 +0000
Message-ID: <351394.r2425604174@nixpkgs.nixlore.dev>
In-Reply-To: <351394@nixpkgs.nixlore.dev>
References: <351394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351394#pullrequestreview-2425604174
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for documenting this, looks good to me.

You could also point to the upstream issue that necessitated this change, if you like: https://github.com/awslabs/aws-c-common/issues/844
This is a workaround for invalid upstream packaging of CMake modules, which might explain a bit better why we need this hook.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
