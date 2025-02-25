From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lavacli: init at 2.2.0
Date: Tue, 25 Feb 2025 12:21:29 +0000
Message-ID: <384855.c2681781090@nixpkgs.nixlore.dev>
In-Reply-To: <384855@nixpkgs.nixlore.dev>
References: <384855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384855#issuecomment-2681781090
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `meta.mainProgram` attribute explicitly in the last version, even though it worked without, and I couldn't spot any warnings about it. I hope this matches the current expectations.
