From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 07:26:27 +0000
Message-ID: <265935.c1801232215@nixpkgs.nixlore.dev>
In-Reply-To: <265935@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#issuecomment-1801232215
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `xgcc` processes in `Activity Monitor.app`, so I guess those `configure` failures weren’t important enough to prevent clang 16 from being able to build a functioning stage 1 GCC. It’s almost 2:30 AM here, so I need to get some sleep. I’ll let this build and one against master (using clang 11) run and check on it in the morning.
