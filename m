From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I can't compile my C++ program
Date: Fri, 01 Mar 2024 09:31:55 +0000
Message-ID: <291943.c1972833858@nixpkgs.nixlore.dev>
In-Reply-To: <291943@nixpkgs.nixlore.dev>
References: <291943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291943#issuecomment-1972833858
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dinhokusanagi you'd simply package the application (ideally using the same expression as the shell uses) and deploy it via Nix.

I'm going to close this issue now because this is a bug tracker, not a public forum for general discussion and help Q&A. Please use the Discourse forum for that purpose.
