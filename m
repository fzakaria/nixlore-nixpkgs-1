From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Mon, 02 Jun 2025 21:28:10 +0000
Message-ID: <413357.c2932568859@nixpkgs.nixlore.dev>
In-Reply-To: <413357@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#issuecomment-2932568859
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to nixpkgs and thank you for your contribution!
> 
> I have some minor comments for which I provided you suggestions. Feel free to reach out if you have questions.
> 
> When I try to start the wrapped variant, I get the following error followed by a trace trap (core dumped): `Settings schema 'io.github.nozwock.Packet' is not installed` This could however also be an error on my side. I am not that versed in GTK apps' packaging.

the packet bin works but not the .packet-wrapped, isn't that standard behavior?

Shouldn't the packet bin call the .packet-wrapped bin with environment modifications?
