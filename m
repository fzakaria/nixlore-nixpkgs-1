From: "gerpiet" <gerpiet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation: network not working due to vmnet module failing to load
Date: Thu, 17 Apr 2025 11:41:34 +0000
Message-ID: <398956.c2812606742@nixpkgs.nixlore.dev>
In-Reply-To: <398956@nixpkgs.nixlore.dev>
References: <398956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398956#issuecomment-2812606742
X-GitHub-Login: gerpiet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the combination Gnome and VMWare on unstable does not work. For me, enabling COSMIC does not work either. I was able to boot my system by enabling KDE Plasma6. As the author mentioned, the network in the virtual machine does not work in any case.
