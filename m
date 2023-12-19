From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Tue, 19 Dec 2023 17:10:50 +0000
Message-ID: <273740.c1863174373@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#issuecomment-1863174373
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented the suggested changes! **Update:** I have also written some basic tests for the wrapper, exposed at `tectonic.passthru.tests`. The tests are forced to run in a `--no-sandbox` build, since the tectonic build always requires internet access.

Result of `nixpkgs-review pr 273740` run on x86_64-linux [(details)](https://github.com/bryango/nix-build-action/actions/runs/7204404228/job/19789583160)

  4 packages built:

- biber-for-tectonic
- biber-for-tectonic.devdoc
- tectonic
- tectonic-unwrapped
