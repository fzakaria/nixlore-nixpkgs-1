From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Sat, 14 Jun 2025 21:46:27 +0000
Message-ID: <416567.rc2147347797@nixpkgs.nixlore.dev>
In-Reply-To: <416567.rc2146330918@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev> <416567.rc2146330918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#discussion_r2147347797
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    # This is a fork of abcminiuser/python-elgato-streamdeck targeted at StreamController.
> +    description = "Python library to control the Elgato Stream Deck";
> +    homepage = "https://github.com/StreamController/streamcontroller-python-elgato-streamdeck";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      majiir

It looks like both versions are being actively maintained, so I think the way you have handled it here is correct.
