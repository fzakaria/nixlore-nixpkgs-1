From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix permissions on shared directories
Date: Fri, 29 Nov 2024 09:40:50 +0000
Message-ID: <360022.r2469501812@nixpkgs.nixlore.dev>
In-Reply-To: <360022@nixpkgs.nixlore.dev>
References: <360022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360022#pullrequestreview-2469501812
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Not familiar with the module, but wonder if it could use `systemd.tmpfiles.settings`  instead, which would handle this correctly.
