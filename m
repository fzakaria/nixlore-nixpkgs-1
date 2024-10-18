From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sdrangel
Date: Fri, 18 Oct 2024 06:10:49 +0000
Message-ID: <349450.c2421510898@nixpkgs.nixlore.dev>
In-Reply-To: <349450@nixpkgs.nixlore.dev>
References: <349450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349450#issuecomment-2421510898
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on Hydra:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.sdrangel.x86_64-linux
https://hydra.nixos.org/build/274784914

Should have been fixed upstream in:
https://github.com/f4exb/sdrangel/pull/2245
https://github.com/f4exb/sdrangel/pull/2245/commits/5103b270918e362907445c64e328032755bab225
that is included in `7.22.1`

Update to `7.22.1` was merged ~4 days ago, so it is just a matter of waiting until it gets to unstable:
https://github.com/NixOS/nixpkgs/pull/346895
