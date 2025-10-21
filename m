From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: requires root for btrfs mounts
Date: Tue, 21 Oct 2025 09:03:17 +0000
Message-ID: <417803.c3425522635@nixpkgs.nixlore.dev>
In-Reply-To: <417803@nixpkgs.nixlore.dev>
References: <417803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417803#issuecomment-3425522635
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a duplicate at all. This issue is about `nixos-generate-config` failing entirely. #53177 is about `nixos-generate-config` running successfully but creating an incorrect result.

@qweered are you closing issues because you're planning on fixing all these issues in one go? Or just to 'clean up'?
