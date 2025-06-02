From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Mon, 02 Jun 2025 21:16:39 +0000
Message-ID: <413357.r2889904959@nixpkgs.nixlore.dev>
In-Reply-To: <413357@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#pullrequestreview-2889904959
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs and thank you for your contribution!

I have some minor comments for which I provided you suggestions. Feel free to reach out if you have questions.

When I try to start the wrapped variant, I get the following error followed by a trace trap (core dumped):
`Settings schema 'io.github.nozwock.Packet' is not installed`
This could however also be an error on my side. I am not that versed in GTK apps' packaging.
