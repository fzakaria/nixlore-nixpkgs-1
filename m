From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Sat, 25 Jan 2025 00:02:40 +0000
Message-ID: <374021.c2613626249@nixpkgs.nixlore.dev>
In-Reply-To: <374021@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#issuecomment-2613626249
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports usually fail due to conflicts. In this case, previous updates were not backported, so it conflicts. I manually created the backport PR: https://github.com/NixOS/nixpkgs/pull/376545
