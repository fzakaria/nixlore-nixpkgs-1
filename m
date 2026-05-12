From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Append PATH in wrapper script
Date: Tue, 12 May 2026 07:47:28 +0000
Message-ID: <400665.c4428394942@nixpkgs.nixlore.dev>
In-Reply-To: <400665@nixpkgs.nixlore.dev>
References: <400665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400665#issuecomment-4428394942
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @TheGlitch76.

I’d appreciate if you could review #519232, since it tackles the same issue.
I think the fix proposed there integrates a bit better, since it tries to be idempotent with the addition to `PATH`.
