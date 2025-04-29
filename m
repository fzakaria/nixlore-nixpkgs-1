From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Use mkImageMediaOverride for filesystem attributes of various images
Date: Tue, 29 Apr 2025 03:11:21 +0000
Message-ID: <397330.c2837321687@nixpkgs.nixlore.dev>
In-Reply-To: <397330@nixpkgs.nixlore.dev>
References: <397330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397330#issuecomment-2837321687
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding was that this change would not break nixos configs. But this seems to set the priority of the image filesystem attributes higher than your deployment definition's filesystem attributes. This is terrible UX, and will likely break many people's existing deployments irrecoverably when they bump nixpkgs.
