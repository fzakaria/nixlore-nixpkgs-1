From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lib: add Install WantedBy section to make units similar to upstream ones
Date: Tue, 02 Jan 2024 22:09:39 +0000
Message-ID: <266370.c1874625835@nixpkgs.nixlore.dev>
In-Reply-To: <266370@nixpkgs.nixlore.dev>
References: <266370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266370#issuecomment-1874625835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why only service units? Other unit types have `wantedBy`.

Good catch. Made it a bit more generic and added it to more units.
