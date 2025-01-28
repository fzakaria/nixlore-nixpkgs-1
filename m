From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mdatp
Date: Tue, 28 Jan 2025 23:34:30 +0000
Message-ID: <348654.c2620271052@nixpkgs.nixlore.dev>
In-Reply-To: <348654@nixpkgs.nixlore.dev>
References: <348654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348654#issuecomment-2620271052
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started cobbling together a flake with a system module: https://github.com/epetousis/nix-mdatp

It is extremely hacky so far, currently I am mostly using the libs from inside the .deb package, and the daemon itself doesn't appear to be working properly. Running a health check outputs an "Input/output error", and viewing the service logs shows a bunch of random "No such file or directory" errors. Hopefully someone with more time than me sees this and can use this as a starting point for debugging.
