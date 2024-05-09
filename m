From: "Cu3PO42" <Cu3PO42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: anyconnect
Date: Thu, 09 May 2024 11:44:56 +0000
Message-ID: <306647.c2102506579@nixpkgs.nixlore.dev>
In-Reply-To: <306647@nixpkgs.nixlore.dev>
References: <306647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306647#issuecomment-2102506579
X-GitHub-Login: Cu3PO42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Unfortunately my organization is still using the older IPSec protocol with AnyConnect. This is, as far as I can tell, not supported by OpenConnect. The older vpnc does support this, but cannot authenticate via PKCS#11. At the current time, I do not think I can connect via anything but the proprietary client.~~

There is some prior work in #265443.

**EDIT**: Despite the SSL connection not working from the proprietary client on Windows, it is working perfectly fine from OpenConnect, so I'm happy for now. That said, I did invest some time into trying to get the proprietary client to run and I believe it may have worked, however their "Secure Firewall" security scanner that runs on your device failed, allegedly in an XML parsing step, and refused to connect me.
