From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.9.1 -> 2.0.0
Date: Sun, 06 Oct 2024 12:41:29 +0000
Message-ID: <343413.c2395426440@nixpkgs.nixlore.dev>
In-Reply-To: <343413@nixpkgs.nixlore.dev>
References: <343413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343413#issuecomment-2395426440
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being unclear; the OpenJDK changes are batched up waiting for the next `staging` cycle, as they cause a large number of rebuilds. I’ll handle rebasing the OpenJDK changes on `master` and ensuring this package continues to build on OpenJDK 23, but I don’t know how to test Sparrow. Is it reasonable to assume that it will work if it builds correctly?
