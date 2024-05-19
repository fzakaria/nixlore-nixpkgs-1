From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Sun, 19 May 2024 22:05:08 +0000
Message-ID: <299830.c2119373764@nixpkgs.nixlore.dev>
In-Reply-To: <299830@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#issuecomment-2119373764
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xytovl pointed out to me in Discord that the URLs for the patches are based on the master branch and that I should change it to the version tag. My problem is, I don't know how to reference the wivrn version attribute in the monadoSrc derivation. Using ${finalAttrs.version} will return the version specified for Monado. How should I go about this?
