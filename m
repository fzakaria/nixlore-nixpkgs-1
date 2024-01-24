From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: disable log upload by default
Date: Wed, 24 Jan 2024 01:04:53 +0000
Message-ID: <263717.c1907176703@nixpkgs.nixlore.dev>
In-Reply-To: <263717@nixpkgs.nixlore.dev>
References: <263717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263717#issuecomment-1907176703
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is theoretically already exposed as part of `extraUpFlags` (`--no-logs-no-support`), and I fully agree that we shouldn't now change default behaviour and keep the decision to deviate from defaults for the user.

I think it would make sense to expose this as a direct option in the module only when expanding the module to explicitly cover more settings, and even then I think that risks some compatibility issues to current users coming up.
