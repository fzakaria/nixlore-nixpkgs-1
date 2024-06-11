From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glamoroustoolkit: binaries do not work OOTB exact program not version locked (will DL lastest)
Date: Tue, 11 Jun 2024 21:45:49 +0000
Message-ID: <316017.c2161652496@nixpkgs.nixlore.dev>
In-Reply-To: <316017@nixpkgs.nixlore.dev>
References: <316017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316017#issuecomment-2161652496
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What changes are you talking about? If I want to update I can update via Nix. Or is the image self-updating at other times? 

When you open an image with glamoroustoolkit, the image is modified and you save the state back to the image file itself (this is how smalltalk based stuff works) that means you can't have the image inside nix store.
