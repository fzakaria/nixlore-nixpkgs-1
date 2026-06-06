From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to enable iotop with delayacct tracking in kernel
Date: Sat, 06 Jun 2026 07:52:50 +0000
Message-ID: <363452.c4637873969@nixpkgs.nixlore.dev>
In-Reply-To: <363452@nixpkgs.nixlore.dev>
References: <363452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363452#issuecomment-4637873969
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, merged now! Note, I rebased on latest master to fix the merge conflict, cleaned up the implementation (e.g., by renaming the option to `enableDelayacct`), and fixed the commit message.
