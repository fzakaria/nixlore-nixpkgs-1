From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid storing secret API keys in nix store in oink module
Date: Sun, 08 Sep 2024 02:12:37 +0000
Message-ID: <340376.c2336516267@nixpkgs.nixlore.dev>
In-Reply-To: <340376@nixpkgs.nixlore.dev>
References: <340376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340376#issuecomment-2336516267
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah to my knowledge oink only supports passing keys through the config file. It wouldn't be hard to add a config override option but that sort of defeats the purpose of the module.
