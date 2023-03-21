From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interface for optional unfree dependencies
Date: Tue, 21 Mar 2023 19:07:12 +0000
Message-ID: <295032.c1988792937@nixpkgs.nixlore.dev>
In-Reply-To: <295032@nixpkgs.nixlore.dev>
References: <295032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295032#issuecomment-1988792937
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need a documented way to handle this, so packages behave consistently.

As far as I can tell, we are already handling this consistently.  There are no packages in Nixpkgs that I can find that modify their behaviour based on `config.allowUnfree`, and there's a good reason for that: if they did, people with `allowUnfree` enabled wouldn't benefit from Hydra builds.  I really don't think there's anything to do here, other than to document the reality that we don't modify packages based on `config.allowUnfree`.
