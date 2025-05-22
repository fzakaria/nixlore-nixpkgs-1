From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: 1.18.4 -> 1.18.5
Date: Thu, 22 May 2025 07:59:52 +0000
Message-ID: <409664.c2900271344@nixpkgs.nixlore.dev>
In-Reply-To: <409664@nixpkgs.nixlore.dev>
References: <409664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409664#issuecomment-2900271344
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this backported the fixes for LLVM 19 / GCC 15, checking if it now builds without any patches

Edit: Yup it does! Removing patches as part of the update.
