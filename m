From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to choose between gpl3Only and gpl3Plus, deprecate gpl3
Date: Fri, 19 Apr 2024 11:54:07 +0000
Message-ID: <304000.c2066414570@nixpkgs.nixlore.dev>
In-Reply-To: <304000@nixpkgs.nixlore.dev>
References: <304000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304000#issuecomment-2066414570
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should definitely warn about deprecated licenses. But I don't think borgo will notice warnings, will it?

On the borgo side, could this be addressed by setting `config.blocklistedLicenses` to include all the deprecated ones?
