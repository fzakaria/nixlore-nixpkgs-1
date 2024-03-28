From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: missing /etc/wpa_supplicant.conf
Date: Thu, 28 Mar 2024 10:53:39 +0000
Message-ID: <299466.c2024906317@nixpkgs.nixlore.dev>
In-Reply-To: <299466@nixpkgs.nixlore.dev>
References: <299466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299466#issuecomment-2024906317
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the logic of `allowAuxiliaryImperativeNetworks`, but I think you're supposed to provide the file yourself.
I guess it could be `touch`ed if wpa_supplicant fails without one.
