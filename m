From: "Azd325" <Azd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gex: 0.6.3. -> 0.6.4
Date: Tue, 14 Nov 2023 10:35:29 +0000
Message-ID: <267275.c1809948936@nixpkgs.nixlore.dev>
In-Reply-To: <267275@nixpkgs.nixlore.dev>
References: <267275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267275#issuecomment-1809948936
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanrichter Btw do we need still `libgit2_1_6` in the `builtinputs`. It seems that we use the `libgit` from cargo with an higher version.
