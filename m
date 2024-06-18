From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Tue, 18 Jun 2024 22:54:33 +0000
Message-ID: <320396.c2177217927@nixpkgs.nixlore.dev>
In-Reply-To: <320396@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#issuecomment-2177217927
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice ofBorg failed to build the derivation, I'm looking into that now...

I figured it out. At some point between when I branched off master and now, the shell quoting changed. I just decided to be less clever about substituting in the build date and hard coded 1980-01-01-00-00.
