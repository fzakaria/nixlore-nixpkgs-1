From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 12 Dec 2023 04:22:51 +0000
Message-ID: <273641.rc1423385759@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1423352036@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1423352036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1423385759
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      description = "A simple real time electronic circuit simulator";
> +      longDescription = ''
> +       SimulIDE is  a simple real time electronic circuit simulator, intended for hobbyist or students to learn and experiment with analog and digital electronic circuits and microcontrollers.
> +       It supports PIC, AVR , Arduino and other MCUs and MPUs.
> +       '';
> +      homepage = "https://simulide.com/";
> +      mainProgram = "simulide";
> +      license = licenses.gpl3;

Sorry about that, but now I corrected it. It is ```licences.gpl3Only```.
