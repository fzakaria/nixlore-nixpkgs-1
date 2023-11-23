From: "qitta" <qitta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No /dev/spidev0.0 after enabling device tree overlay on raspberry pi 4
Date: Thu, 23 Nov 2023 08:53:37 +0000
Message-ID: <268713.c1824013083@nixpkgs.nixlore.dev>
In-Reply-To: <268713@nixpkgs.nixlore.dev>
References: <268713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268713#issuecomment-1824013083
X-GitHub-Login: qitta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ramonacat Thanks again, using rpi4 kernel solved the permission issue and my spidev connected display seems to work now!

I am still not sure why the initial approach using the device tree overlay does not work - can somebody confirm if this is a bug or am I missing something?
