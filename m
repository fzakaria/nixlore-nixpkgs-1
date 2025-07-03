From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: refactor json.load() logic for better error message
Date: Thu, 03 Jul 2025 07:35:03 +0000
Message-ID: <421916.c3031204816@nixpkgs.nixlore.dev>
In-Reply-To: <421916@nixpkgs.nixlore.dev>
References: <421916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421916#issuecomment-3031204816
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![20250703_09h34m27s_grim](https://github.com/user-attachments/assets/ef5b3350-37e5-41f5-8445-086d1f361b7f)
The error message now looks like this. Since the remaining logic is never reached, the stack trace is much shorter and clearer.
