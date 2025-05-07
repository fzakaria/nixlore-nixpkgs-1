From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix update providers script and update aws terraform provider to prove it works
Date: Wed, 07 May 2025 22:48:29 +0000
Message-ID: <405081.r2823374746@nixpkgs.nixlore.dev>
In-Reply-To: <405081@nixpkgs.nixlore.dev>
References: <405081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405081#pullrequestreview-2823374746
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will downgrade providers that are already on an unstable version, e.g. proxmox.
