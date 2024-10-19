From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Sat, 19 Oct 2024 00:31:11 +0000
Message-ID: <334557.c2423405133@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2423405133
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue with delaying `nixos-rebuild` is fairly convincing to me. I still think it's sort of... *logically* incorrect, because this really isn't what systemd ordering is supposed to mean. But delaying a deployment like that is indeed a problem and this is a fairly pragmatic solution.
