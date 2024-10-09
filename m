From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: bring back enablePrivSep option, nixos/release-notes: remove duplicate note
Date: Wed, 09 Oct 2024 20:58:33 +0000
Message-ID: <347578.c2403417302@nixpkgs.nixlore.dev>
In-Reply-To: <347578@nixpkgs.nixlore.dev>
References: <347578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347578#issuecomment-2403417302
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just brought back the build option because it may be useful on other distros. The rest... I don't see why you would use it on NixOS, given with the service running unprivileged. Am I missing something?
