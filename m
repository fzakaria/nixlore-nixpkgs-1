From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules: improve cross-compilation support
Date: Fri, 31 May 2024 14:04:52 +0000
Message-ID: <270242.c2142271908@nixpkgs.nixlore.dev>
In-Reply-To: <270242@nixpkgs.nixlore.dev>
References: <270242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270242#issuecomment-2142271908
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tie Hello!

Sorry for the late reply, and thank you for your work on improving cross-compilation support for Ruby packages :smile: 

Your changes looks good to me, but unfortunately I don't have a computer powerful enough to test your changes (cross-compilation + ~2500 rebuilds) and check that everything's OK on my end.

As your PR targets the `staging` branch, I think we can merge and check that the builds are OK on Hydra during the next staging-next cycle?
