From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Sat, 06 Jan 2024 02:08:27 +0000
Message-ID: <279009.r1807146644@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#pullrequestreview-1807146644
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the `mkMerge` necessary for the merging or could you get away with a simple `lib.optional` and `++` ? Other than that, it looks mostly good to me. Is there a way to easily verify it's doing what it's supposed to do on a x86 machine? Just running some FPS stuff?
