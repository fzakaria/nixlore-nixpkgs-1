From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Mon, 01 Jan 2024 19:32:59 +0000
Message-ID: <278114.rc1439075451@nixpkgs.nixlore.dev>
In-Reply-To: <278114.r1799854526@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.r1799854526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1439075451
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprevents/default.nix b/pkgs/tools/wayland/hyprevents/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +  passthru.scriptName = "hyprevents";
> +
> +  meta = with lib; {
> +    description = "Invoke shell functions in response to Hyprland socket2 events. Forked from hyprwm.";
> +    homepage = "https://github.com/vilari-mickopf/hyprevents";
> +    maintainers = with maintainers; [ ];

Are you willing to maintain this package? If so, you can add yourself as a maintainer
