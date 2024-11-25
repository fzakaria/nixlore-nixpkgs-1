From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutterPackages-source.*.engine`: no `/out/host_*/gen/` in engine output?
Date: Mon, 25 Nov 2024 15:27:14 +0000
Message-ID: <358937.c2498329908@nixpkgs.nixlore.dev>
In-Reply-To: <358937@nixpkgs.nixlore.dev>
References: <358937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358937#issuecomment-2498329908
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to run `flutter --local-engine=host_debug_unopt --local-engine-host=host_debug_unopt build bundle` with `--debug`.
