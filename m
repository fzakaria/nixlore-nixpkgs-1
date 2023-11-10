From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lib: add Install WantedBy section to make units similar to upstream ones
Date: Fri, 10 Nov 2023 08:59:44 +0000
Message-ID: <266370.c1805338834@nixpkgs.nixlore.dev>
In-Reply-To: <266370@nixpkgs.nixlore.dev>
References: <266370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266370#issuecomment-1805338834
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why only service units? Other unit types have `wantedBy`.
