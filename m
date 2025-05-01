From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Thu, 01 May 2025 06:35:20 +0000
Message-ID: <402198.c2844198836@nixpkgs.nixlore.dev>
In-Reply-To: <402198@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#issuecomment-2844198836
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsLLVM.linux` was failing to find Arm NEON headers, fixed it and the build works.
