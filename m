From: "Philzen" <Philzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio with nixpkgs-provided SDK does not work
Date: Mon, 23 Feb 2026 16:24:38 +0000
Message-ID: <355045.c3945810748@nixpkgs.nixlore.dev>
In-Reply-To: <355045@nixpkgs.nixlore.dev>
References: <355045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355045#issuecomment-3945810748
X-GitHub-Login: Philzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying this for days now in order to bootstrap a react-native/expo project and was trilled to read @numinit's and @musjj's replies above. Also tried creating that `local.properties` with an `sdk.dir` key manually. However, whatever i try – the entry in the main menu stays greyed out

https://github.com/user-attachments/assets/884f97a9-5969-4947-8eb4-be16327adc24

and when i open a project and then try to create a new virtual device from the device manager it always comes up with

https://github.com/user-attachments/assets/568fb573-c567-4271-bd7d-e294f7e3e474

… following the "Configure SDK" path won't do anything as all the options are greyed out there as well. Contrary to this behavior the SDK path and the SDK components brought in via `shell.nix` all show up fine in the SDK manager reached via IDE settings, referring to the nix store path.

Notably, there is no Android SDK shown in the Project Structure… Dialogue – if i try to add it there, the browse dialogue will accept that nix store path, but on confirmation the SDK simply won't show up as being added.

I'm at the point of giving up here and only using nix to provide bun and node, while resorting to requiring the IDE and emulators as a "classical" user-space installation.
