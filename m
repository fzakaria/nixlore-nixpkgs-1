From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Thu, 07 May 2026 11:56:43 +0000
Message-ID: <398998.c4396880751@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-4396880751
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dotlambda, the upstream fix was merged, I built your package with few fixes/edits (namely using latest pnpm, fixing location of the patched file and using up-to-date pnpm hooks to fix warnings) and update to latest version locally and it seems to work without any issue, would you consider updating the PR?
