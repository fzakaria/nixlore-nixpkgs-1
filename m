From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lgogdownloader 3.12: terminate called after throwing an instance of 'std::length_error'
Date: Wed, 18 Sep 2024 18:33:18 +0000
Message-ID: <342829.c2359152919@nixpkgs.nixlore.dev>
In-Reply-To: <342829@nixpkgs.nixlore.dev>
References: <342829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342829#issuecomment-2359152919
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try `nix run github:ludovicopiero/nixpkgs/lgogdownloader/fix-tidy#lgogdownloader -- --game wolfenstein_the_old_blood --download --language de`. I moved the html-tidy to buildInputs.
