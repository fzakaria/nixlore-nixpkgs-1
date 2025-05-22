From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Thu, 22 May 2025 10:21:46 +0000
Message-ID: <409441.c2900689404@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2900689404
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I copy pasted from the nixpkgs module. While `cfg` here is actually `config.services.displayManager.cosmic-greeter`, I'd suggest you replace `cfg.package` with `pkgs.cosmic-greeter` for the moment, to keep things consistent.
