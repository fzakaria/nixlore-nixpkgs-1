From: "Chais" <Chais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] goverlay: 0.7.1 -> 1.2
Date: Thu, 26 Dec 2024 20:25:25 +0000
Message-ID: <368202.c2563078546@nixpkgs.nixlore.dev>
In-Reply-To: <368202@nixpkgs.nixlore.dev>
References: <368202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368202#issuecomment-2563078546
X-GitHub-Login: Chais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wait, I missed that CI is failing on formatting right now. Other than that though, this looks good to me!

@kira-bruneau I saw the formatting check failing but was unsure if it's something that should be remedied, given that `nixfmt` mostly pulls arrays into fewer lines and most files have one element per line.
