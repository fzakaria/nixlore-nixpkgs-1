From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: kaldi: fix build
Date: Fri, 23 May 2025 19:19:00 +0000
Message-ID: <410200.c2905560251@nixpkgs.nixlore.dev>
In-Reply-To: <410200@nixpkgs.nixlore.dev>
References: <410200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410200#issuecomment-2905560251
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change the PR and commit titles to use lowercase `kaldi`, the CI is case-sensitive.

> Instead of figuring out why there are dangling symlinks, you disabled the check.

Allegedly this is the correct action (if the cause is upstream's code). Though I've no idea the cause in this case.
