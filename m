From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: _2ship2harkinian
Date: Fri, 16 Aug 2024 22:20:36 +0000
Message-ID: <335171.c2294386131@nixpkgs.nixlore.dev>
In-Reply-To: <335171@nixpkgs.nixlore.dev>
References: <335171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335171#issuecomment-2294386131
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Yes, `pkg-config` should be in `nativeBuildInputs`, whoops. Something in the recent staging-next merge must be checking for this now.
