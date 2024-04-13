From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: Split outputs to reduce closure size
Date: Sat, 13 Apr 2024 23:22:40 +0000
Message-ID: <302351.c2053794693@nixpkgs.nixlore.dev>
In-Reply-To: <302351@nixpkgs.nixlore.dev>
References: <302351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302351#issuecomment-2053794693
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now tested this with my workflow -- everything works as it should. (I'm using the agda-mode for Emacs, however I'm not using emacsPackages.agda-mode.) Thank you for your work! Unfortunately I cannot comment on your question regading `outputsToInstall`.

I propose to handle the issue of unconditional dependency on GHC at some later point and don't hold off this pull request just for that reaon.
