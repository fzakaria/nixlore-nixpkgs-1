From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jjui: set version in ldflags and add versionCheckHook
Date: Thu, 19 Jun 2025 08:09:27 +0000
Message-ID: <417773.r2942026709@nixpkgs.nixlore.dev>
In-Reply-To: <417773@nixpkgs.nixlore.dev>
References: <417773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417773#pullrequestreview-2942026709
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hah, it finally works! Wonderful. Since setting the flag did not register in Golang tooling properly up until now, we could not add the hook.

Reviewed-by: Adda0 <Adda0@users.noreply.github.com>
