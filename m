From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Mon, 20 May 2024 16:21:55 +0000
Message-ID: <299830.c2120781461@nixpkgs.nixlore.dev>
In-Reply-To: <299830@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#issuecomment-2120781461
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Xytovl pointed out to me in Discord that the URLs for the patches are based on the master branch and that I should change it to the version tag. My problem is, I don't know how to reference the wivrn version attribute in the monadoSrc derivation. Using ${finalAttrs.version} will return the version specified for Monado. How should I go about this?

Use a let. I've opened a PR with some refactoring that fixes that, among other things: https://github.com/PassiveLemon/nixpkgs/pull/1/
