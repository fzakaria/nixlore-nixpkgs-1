From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: ensure consistent hashes by setting file permissions after fetching
Date: Mon, 10 Feb 2025 15:53:25 +0000
Message-ID: <350063.c2648474076@nixpkgs.nixlore.dev>
In-Reply-To: <350063@nixpkgs.nixlore.dev>
References: <350063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350063#issuecomment-2648474076
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obreitwi There were many changes in pnpm 10, and since not many packages are using it yet, we can afford to change the permissions and therefore the hashes if needed. Would you mind checking whether this bug is reproducible with pnpm 10?
