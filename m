From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Euro symbol not displayed on console (consider adding console.keyMapToggle)
Date: Thu, 04 Apr 2024 03:15:19 +0000
Message-ID: <301419.c2036097906@nixpkgs.nixlore.dev>
In-Reply-To: <301419@nixpkgs.nixlore.dev>
References: <301419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301419#issuecomment-2036097906
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `console.useXkbConfig` it works if i switch to a virtual console directly after the rebuild. 
It displays the euro symbol. But it stops working on the first reboot.
