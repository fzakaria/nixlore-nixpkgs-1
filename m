From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snapcraft: 8.9.2 -> 8.9.4
Date: Fri, 13 Jun 2025 18:00:50 +0000
Message-ID: <416454.c2971143480@nixpkgs.nixlore.dev>
In-Reply-To: <416454@nixpkgs.nixlore.dev>
References: <416454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416454#issuecomment-2971143480
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with many of `E           AssertionError: assert '--runtime linux-x64' in '--runtime linux-arm64'`.

May platforms=linux is wrong and it should only be x86?
