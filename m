From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: mongodb-5_0 -> mongodb-7_0; mongodb-5_0: drop; unifi: unifi7 -> unifi8; unifi{7,-video}: drop
Date: Tue, 01 Oct 2024 02:30:45 +0000
Message-ID: <345625.c2384658392@nixpkgs.nixlore.dev>
In-Reply-To: <345625@nixpkgs.nixlore.dev>
References: <345625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345625#issuecomment-2384658392
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `unifi` module still calls for `mongodb-5_0` https://github.com/NixOS/nixpkgs/blob/9682b2197dabc185fcca802ac1ac21136e48fcc2/nixos/modules/services/networking/unifi.nix#L42

It does seem like controller > 8.1 [supports 7 though](https://community.ui.com/releases/UniFi-Network-Application-8-1-113/af46fd38-8afe-4cef-8de1-89636b02b52c).
