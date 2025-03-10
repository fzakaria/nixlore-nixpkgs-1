From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Mon, 10 Mar 2025 16:34:24 +0000
Message-ID: <387642.c2711180931@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2711180931
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, on the NixOS system, keep them as linked to /etc/dovecot/modules for that reason, so you don't have to hardcode the path. But in the packages there's no reason to do that. Basically like it was before.
