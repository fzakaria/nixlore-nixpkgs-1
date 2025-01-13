From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow overriding duplicates in DLL dependencies at dotnet-sdk-setup-hook.sh
Date: Mon, 13 Jan 2025 19:54:13 +0000
Message-ID: <373492.c2588064299@nixpkgs.nixlore.dev>
In-Reply-To: <373492@nixpkgs.nixlore.dev>
References: <373492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373492#issuecomment-2588064299
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was sort of done intentionally to catch duplicate packages.  Really the deps.json shouldn't include packages that are provided by nixpkgs.  Are you calling `nuget-to-json` directly instead of using `fetch-deps`?
