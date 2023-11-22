From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11 with linuxPackages_latest
Date: Wed, 22 Nov 2023 14:33:03 +0000
Message-ID: <269037.c1822885954@nixpkgs.nixlore.dev>
In-Reply-To: <269037@nixpkgs.nixlore.dev>
References: <269037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269037#issuecomment-1822885954
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the nvidia driver assumed to be generally compatible with any future kernel version when it is clearly not?

The nvidia-x11 packages should mark themselves broken when newer than the last known good kernel version. The last known good kernel version should then manually be bumped when verified to be working.
