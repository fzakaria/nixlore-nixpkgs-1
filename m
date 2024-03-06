From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: 1.0 -> 1.1.1
Date: Wed, 06 Mar 2024 10:46:44 +0000
Message-ID: <293731.c1980585090@nixpkgs.nixlore.dev>
In-Reply-To: <293731@nixpkgs.nixlore.dev>
References: <293731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293731#issuecomment-1980585090
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin one will build failed because the default filesystem is case-insensitive APFS and there are both src and Src in source dir in the new release. It should be reported to upstream (Aloxaf/fzf-tab#420) or patch in nixpkgs specially. If someone would like to do it, PR is welcome.
