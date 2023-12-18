From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Mon, 18 Dec 2023 11:11:00 +0000
Message-ID: <273740.c1860180591@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#issuecomment-1860180591
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid your work would be forgotten while we wait for upstream, and the issue will persist and most users won't get a proper fix as proposed here. We agree upon many of the changes and they aren't too entangled to the upstream PR IMO. Let's commit to Nixpkgs in the meantime the following commits:

- `maintainers: add bryango`
- `tectonic: add bryango as maintainer`
- `biber-for-tectonic: init at 2.17` # With you & I as maintainers
- `tectonic: redefine it as a wrapper derivation, using biber-for-tectonic`

In the last commit, add a comment that mentions your upstream PR, and that ideally the web bundle of the wrapped tectonic should use a pinned texlive bundle, to ensure reproducibility... I think you had a good phrased comment in the current PR that you can start with.
