From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix appliance-repart-image NixOS VM test
Date: Sat, 27 Jan 2024 16:30:13 +0000
Message-ID: <284174.c1913249904@nixpkgs.nixlore.dev>
In-Reply-To: <284174@nixpkgs.nixlore.dev>
References: <284174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284174#issuecomment-1913249904
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I generally agree with @arianvp.

 @jmbaur are you sure that ovmf is the culprit? Maybe we just need to add an option to the qemu blockdevice declaration? I'll look into this soon too.
