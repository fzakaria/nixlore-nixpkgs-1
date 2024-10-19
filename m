From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bump yoda and rivet to next major versions, switch to hepmc3
Date: Sat, 19 Oct 2024 20:49:01 +0000
Message-ID: <349825.c2424203920@nixpkgs.nixlore.dev>
In-Reply-To: <349825@nixpkgs.nixlore.dev>
References: <349825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349825#issuecomment-2424203920
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 349825` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- herwig
- python312Packages.fastnlo-toolkit
- sherpa
- thepeg

  8 packages built:

- fastnlo-toolkit
- professor
- python311Packages.fastnlo-toolkit
- python311Packages.rivet
- python311Packages.yoda
- rivet (python312Packages.rivet)
- yoda (python312Packages.yoda)
- yoda-with-root
