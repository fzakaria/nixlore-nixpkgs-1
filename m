From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webex 45.2.0.31846 fails to open SAML login window
Date: Fri, 21 Mar 2025 10:55:19 +0000
Message-ID: <391804.c2743014328@nixpkgs.nixlore.dev>
In-Reply-To: <391804@nixpkgs.nixlore.dev>
References: <391804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391804#issuecomment-2743014328
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the those two variables get the client to the SAML page correctly, thank you!
(we had a similar problem with other distributions, but my colleagues solved that with a rollback to 42.12.0.24485)
