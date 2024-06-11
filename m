From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glamoroustoolkit: binaries do not work OOTB exact program not version locked (will DL lastest)
Date: Tue, 11 Jun 2024 18:28:36 +0000
Message-ID: <316017.c2161370956@nixpkgs.nixlore.dev>
In-Reply-To: <316017@nixpkgs.nixlore.dev>
References: <316017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316017#issuecomment-2161370956
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual images can't be in the nix store since changes won't be able to be written back to the image in the store.
