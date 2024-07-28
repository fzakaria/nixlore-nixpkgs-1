From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Sun, 28 Jul 2024 01:49:03 +0000
Message-ID: <327382.c2254308521@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2254308521
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to add an additional module. You can check if `services.ananicy.package`'s pname == `pkgs.ananicy-cpp`'s pname  AND `config.boot.kernelPackages.isHardened == true`, then the override should be applied. 

You could send the patch here and I'll commit it for you, or send another PR after I merge this.
