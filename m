From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hoogle: add extraOptions
Date: Fri, 08 Mar 2024 00:12:13 +0000
Message-ID: <293950.c1984819806@nixpkgs.nixlore.dev>
In-Reply-To: <293950@nixpkgs.nixlore.dev>
References: <293950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293950#issuecomment-1984819806
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could specify it as `["--opt" "A"]`, but I will defer to the convention. Users can always do their own escaping if needed.
