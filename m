From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayatana-indicator-sound: init & add to Lomiri
Date: Fri, 19 Apr 2024 07:47:00 +0000
Message-ID: <305127.c2065990049@nixpkgs.nixlore.dev>
In-Reply-To: <305127@nixpkgs.nixlore.dev>
References: <305127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305127#issuecomment-2065990049
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixosTests.lomiri

Edit: Second attempt. The indicator-client doesn't have perfect consistency, #303745 would help alot with that by instead using the actual indicator display of the desktop.

Edit 2: Third attempt, some unrelated issue on ofborg?

Edit 3: Once more, because only aarch64 failed. Thinking the issue was possibly inconsistent element order :confused:.
