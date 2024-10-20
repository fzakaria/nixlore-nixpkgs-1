From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: ensure consistent hashes by setting file permissions after fetching
Date: Sun, 20 Oct 2024 21:27:06 +0000
Message-ID: <350063.c2425232039@nixpkgs.nixlore.dev>
In-Reply-To: <350063@nixpkgs.nixlore.dev>
References: <350063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350063#issuecomment-2425232039
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint!

> Were you using the same pnpm version on the 22.04 and 24.04 ubuntu machines? Would you mind testing it with pnpm 9.12.2?

Yes, we were using the same version in all cases, but it was 9.12.1.

I will check if the inconsistency still occurs with 9.12.2 and report back.
