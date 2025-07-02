From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: Remove dependency on e2fsprogs
Date: Wed, 02 Jul 2025 16:09:44 +0000
Message-ID: <420658.c3028441535@nixpkgs.nixlore.dev>
In-Reply-To: <420658@nixpkgs.nixlore.dev>
References: <420658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420658#issuecomment-3028441535
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly we should just remove the flag from `e2fsprogs` entirely, if it doesn’t change closure size significantly.
