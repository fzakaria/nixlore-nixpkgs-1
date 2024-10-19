From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.graphite-web
Date: Sat, 19 Oct 2024 07:43:27 +0000
Message-ID: <349435.c2423658460@nixpkgs.nixlore.dev>
In-Reply-To: <349435@nixpkgs.nixlore.dev>
References: <349435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349435#issuecomment-2423658460
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick test with the latest commit of `graphite-web`. Unfortunately it's still failing as `imp` is still used.
