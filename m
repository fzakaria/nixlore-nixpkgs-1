From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Thu, 29 Feb 2024 09:02:59 +0000
Message-ID: <282377.c1970697816@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1970697816
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll continue working on the PR to add `extraConfig` / `extraLuaConfig` / `extraScripts` to the WirePlumber module then. If you have some time to spare to take a look at #292115. I'd appreciate comments if you find anything that you'd like changed or are not sure about. The PR is currently still marked as a draft. I'll be posting progress as I make it, and after some clean-up of the commits I'll mark it ready to review. Currently I have a sketch of the options (including hopefully helpful descriptions also describing caveats due to how WirePlumber currently reads config files), but no code just yet to create a config package from these options.
