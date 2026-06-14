From: "niveK77pur" <niveK77pur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supernote-tool: init at 0.4.3; pythonPackages.potracer: init at 0.0.4
Date: Sun, 14 Jun 2026 18:05:49 +0000
Message-ID: <261311.c4702593048@nixpkgs.nixlore.dev>
In-Reply-To: <261311@nixpkgs.nixlore.dev>
References: <261311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261311#issuecomment-4702593048
X-GitHub-Login: niveK77pur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, just wanted to mention that packaging the currently latest version of 0.7.1 is basically the same as what was proposed for 0.4.3 in this PR! I managed to use `build-system` as opposed to `nativeBuildInputs` for what it's worth (I am no expert with python packaging, I picked this up from [an article online](https://wolfgirl.dev/blog/2025-05-15-packaging-multiple-dependent-python-modules-using-hatch-nix/))

I currently keep the supernote-tool packaging in my nixos configuration: https://github.com/niveK77pur/nixos/commit/0ce80e22aae4a01efc4d88b297f98bd83d0adc29

potrace packaging is taken verbatim from this PR.

@Feyorsh already proposed to open a new PR? I could also try opening a new one to supersede this one?
