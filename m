From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] suyu: init at 0.0.3
Date: Thu, 10 Oct 2024 18:08:22 +0000
Message-ID: <347775.c2405744724@nixpkgs.nixlore.dev>
In-Reply-To: <347775@nixpkgs.nixlore.dev>
References: <347775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347775#issuecomment-2405744724
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this needs `hydraPlatforms = [ ];` at the very least. I don’t think we can risk having cache.nixos.org serve code that has been the subject of (multiple?) DMCA takedowns.
