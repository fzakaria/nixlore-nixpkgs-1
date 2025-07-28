From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] valkey: 8.0.3 -> 8.0.4
Date: Mon, 28 Jul 2025 09:04:45 +0000
Message-ID: <425373.c3126265569@nixpkgs.nixlore.dev>
In-Reply-To: <425373@nixpkgs.nixlore.dev>
References: <425373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425373#issuecomment-3126265569
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on https://github.com/valkey-io/valkey/releases, 8.0.4 fixes the same security problems, so why do the larger update on our stable branch?

Do you mean just updating to 8.0.4 on staging-25.05? I’m concerned this might cause merge conflicts between staging-25.05 and staging. That’s why I update it to the same version on both branches .
