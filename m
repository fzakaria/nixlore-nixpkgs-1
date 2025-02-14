From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11 backport] nodejs_22: 22.13.1 -> 22.14.0
Date: Fri, 14 Feb 2025 23:05:29 +0000
Message-ID: <381155.c2660438640@nixpkgs.nixlore.dev>
In-Reply-To: <381155@nixpkgs.nixlore.dev>
References: <381155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381155#issuecomment-2660438640
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would need to update SQLite to 1.49.0, or downgrade to 1.47.1, or patch 1.48.0 somehow. EDIT: that was done with https://github.com/NixOS/nixpkgs/pull/381741
