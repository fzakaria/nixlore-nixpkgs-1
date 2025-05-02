From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5: fix cross compilation
Date: Fri, 02 May 2025 02:51:50 +0000
Message-ID: <399981.c2846202632@nixpkgs.nixlore.dev>
In-Reply-To: <399981@nixpkgs.nixlore.dev>
References: <399981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399981#issuecomment-2846202632
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, https://github.com/NixOS/nixpkgs/pull/401534 does look to have substantially reduced the rebuild count. however, that changeset hasn't made it to master; it's still in staging. so if i were to retarget _this_ PR to master, the rebuild count would go back above 500.

so: staging _is_ the right target for this PR ☹️
