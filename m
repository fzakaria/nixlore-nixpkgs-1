From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new nixos-rebuild switch hang forever
Date: Mon, 04 Nov 2024 15:06:56 +0000
Message-ID: <353450.c2454961316@nixpkgs.nixlore.dev>
In-Reply-To: <353450@nixpkgs.nixlore.dev>
References: <353450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353450#issuecomment-2454961316
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a weird pattern, only the first switch after fresh reboot can success without hanging forever.
Even if I do an immediate `nixos-rebuild switch` following the successful one from fresh reboot with no code change, it hangs forever regardless of enableNg.
![image](https://github.com/user-attachments/assets/d3df6e53-4cd6-4331-9063-d253e703a738)
