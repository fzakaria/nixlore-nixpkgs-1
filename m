From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] sddm hangs on boot with message `Started session c1 of User sddm`
Date: Mon, 03 Mar 2025 16:51:31 +0000
Message-ID: <385679.c2694996530@nixpkgs.nixlore.dev>
In-Reply-To: <385679@nixpkgs.nixlore.dev>
References: <385679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385679#issuecomment-2694996530
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Linux 6.12+?

Using anything that might interact with your GPU directly? (unl0kr, kmscon).

If both of these are true then we should probably look at the default kernel config, given that I have done reports to unl0kr upstream and the devs are as puzzled as I am.
