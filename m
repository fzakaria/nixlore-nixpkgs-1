From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Fri, 05 Jan 2024 01:10:16 +0000
Message-ID: <275544.c1877975902@nixpkgs.nixlore.dev>
In-Reply-To: <275544@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#issuecomment-1877975902
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so. There was some desire to include the binaries of `libvpl` in a separate output (https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1874996483), but I couldn't figure out how to make this work locally (kept hitting errors like `error: cycle detected in build of '...' in the references of output 'bin' from output 'out'`). Maybe someone could make that change later on if it turns out to be needed, but my understanding is that `libvpl` is primarily useful for the library component.
