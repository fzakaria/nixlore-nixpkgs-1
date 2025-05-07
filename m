From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: 4.42.120 -> 4.44.59
Date: Wed, 07 May 2025 15:45:52 +0000
Message-ID: <404906.r2822330965@nixpkgs.nixlore.dev>
In-Reply-To: <404906@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906#pullrequestreview-2822330965
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for taking care of the update. Please don't remove this conditional:
```
lib.optionalString stdenv.hostPlatform.isLinux
```
