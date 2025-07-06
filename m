From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Sun, 06 Jul 2025 11:57:45 +0000
Message-ID: <299542.c3041377488@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3041377488
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto merged #421480 and cassandra changes, by dropping the cassandra changes.
I'm not convinced that `setPackage` is the right solution at this point. See earlier [comment](https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3023395871).
