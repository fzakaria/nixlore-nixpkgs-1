From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal iso does not include git
Date: Sun, 07 Jul 2024 19:22:54 +0000
Message-ID: <325170.c2212544687@nixpkgs.nixlore.dev>
In-Reply-To: <325170@nixpkgs.nixlore.dev>
References: <325170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325170#issuecomment-2212544687
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To inform our decision, our git package is reproducible, so adding git to the minimal iso wouldn't render the iso less reproducible.
