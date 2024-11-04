From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soju NixOS module should support ACME
Date: Mon, 04 Nov 2024 20:08:32 +0000
Message-ID: <353554.c2455605200@nixpkgs.nixlore.dev>
In-Reply-To: <353554@nixpkgs.nixlore.dev>
References: <353554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353554#issuecomment-2455605200
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without that line, the certificates that nginx uses are owned by `acme:nginx`; with it, they're `acme:acme`.
