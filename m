From: "sshilovsky" <sshilovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vosk: init at 0.3.45
Date: Thu, 20 Jun 2024 07:15:36 +0000
Message-ID: <303328.rc1647077061@nixpkgs.nixlore.dev>
In-Reply-To: <303328.rc1646776797@nixpkgs.nixlore.dev>
References: <303328@nixpkgs.nixlore.dev> <303328.rc1646776797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303328#discussion_r1647077061
X-GitHub-Login: sshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    requests
> +    tqdm
> +    websockets
> +  ];
> +
> +  meta = with lib; {
> +    description = "Offline open source speech recognition toolkit";
> +    mainProgram = "vosk-transcriber";

it does provide an executable
