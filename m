From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an ISO from a flake doesn't ensure that experimental-feature flakes is enabled, so `<nixpkgs>` does not evaluate
Date: Tue, 05 Mar 2024 17:25:51 +0000
Message-ID: <292465.c1979277314@nixpkgs.nixlore.dev>
In-Reply-To: <292465@nixpkgs.nixlore.dev>
References: <292465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292465#issuecomment-1979277314
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it seems strange that they cannot share the store path. Do you know off the top of your head how the channel gets set up in the installers?

I usually use [this](https://gist.github.com/tpwrules/b0ab69330ff18da1f9842837ef290740) which I suppose sets up the registry then links the same thing to /etc/nix/inputs. The new way is the flake:nixpkgs element in NIX_PATH? I'm not very familiar with the registry yet to be honest.
