From: "asifakonjee" <asifakonjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-openbangla-keyboard package does not work
Date: Tue, 26 Dec 2023 19:07:21 +0000
Message-ID: <271697.c1869723827@nixpkgs.nixlore.dev>
In-Reply-To: <271697@nixpkgs.nixlore.dev>
References: <271697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271697#issuecomment-1869723827
X-GitHub-Login: asifakonjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/openbangla-keyboard/default.nix#L27
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/openbangla-keyboard/default.nix#L28

I think change of these two lines according to this image will solve the problem. ( I don't know the correct hash = sha256, I just gave this and the correct hash was shown in the build error!)

![Screenshot 20231227 0033](https://github.com/NixOS/nixpkgs/assets/121393032/3dda694a-6647-4bb7-a24f-7239dd85c38a)
