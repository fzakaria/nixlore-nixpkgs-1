From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm-pages: move to by-name, fix build
Date: Mon, 24 Feb 2025 14:59:00 +0000
Message-ID: <384774.c2678715927@nixpkgs.nixlore.dev>
In-Reply-To: <384774@nixpkgs.nixlore.dev>
References: <384774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384774#issuecomment-2678715927
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- version 4.0.0 would require rolling out completely new patch for permissions issues
- version 3.0.20 has has broken paths cjs vs js files and likely some issues after that
- version 3.0.16 fails because vite dependecy is not installed

The only version I was able to get to the working state is 2.1.11 which would mean we're downgrading elm-pages here. I'm not sure how I feel about that.
