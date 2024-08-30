From: "JaKooLit" <JaKooLit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Fri, 30 Aug 2024 11:54:47 +0000
Message-ID: <312452.c2320993345@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2320993345
X-GitHub-Login: JaKooLit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.kernelParams = [
        "systemd.mask=systemd-vconsole-setup.service"
        "systemd.mask=dev-tpmrm0.device"
       ];      
       


Not sure if this is right way... 

but this stopped that annoying 1.5 mins systemd counter adding startup time
 and error vconsole.. is gone
