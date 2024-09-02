From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bwbasic: darwin build fix, derivation cleanup / RFC format
Date: Mon, 02 Sep 2024 04:16:12 +0000
Message-ID: <336730.r2274643198@nixpkgs.nixlore.dev>
In-Reply-To: <336730@nixpkgs.nixlore.dev>
References: <336730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336730#pullrequestreview-2274643198
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that it may be better to use `version` in the url when doing the derivation cleanup, thus also changing to `finalAttrs`.

But someone may think that's not really necessary, so I am not 100% sure.
