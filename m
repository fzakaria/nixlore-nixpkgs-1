From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps to be built from source
Date: Sat, 19 Jul 2025 06:50:53 +0000
Message-ID: <296939.c3091958943@nixpkgs.nixlore.dev>
In-Reply-To: <296939@nixpkgs.nixlore.dev>
References: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939#issuecomment-3091958943
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[arduino-ide]: https://github.com/NixOS/nixpkgs/blob/6e987485eb2c77e5dcc5af4e3c70843711ef9251/pkgs/by-name/ar/arduino-ide/package.nix#L30
[pulsar]: https://github.com/NixOS/nixpkgs/blob/6e987485eb2c77e5dcc5af4e3c70843711ef9251/pkgs/by-name/pu/pulsar/package.nix#L238
[pulsar-docs]: https://pulsar-edit.dev/docs/launch-manual/sections/core-hacking/#requirements-and-dependencies "Hacking the Core |"


* [arduino-ide] (based on theia platform): currently uses appimage
* [pulsar] editor (fork of atom-editor where it all started 😄): 
  while it fetches `.tar.gz` but i don't see any `nodejs`, `yarn*`, etc in inputs to it, while the [upstream build instructions][pulsar-docs] use it.

- theia framework / theia-ide: #323316 ( pulls: 
  #423710 , or 
  #421273 )
