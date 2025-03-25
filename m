From: "SpiritLooper" <SpiritLooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] terraform-providers.proxmox: 2.9.14 -> 3.0.1-rc6
Date: Tue, 25 Mar 2025 08:16:57 +0000
Message-ID: <383041.c2750440058@nixpkgs.nixlore.dev>
In-Reply-To: <383041@nixpkgs.nixlore.dev>
References: <383041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383041#issuecomment-2750440058
X-GitHub-Login: SpiritLooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the version from release-24.11, nothing is working. I encountered the same error mentioned in the GitHub issue.
Using the same configuration, everything works after upgrading this provider.
However, I understand that a major release might not be the right place to backport this upgrade. We can wait for the next release to proceed cautiously.
