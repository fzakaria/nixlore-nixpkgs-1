From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Tue, 16 Jul 2024 05:55:07 +0000
Message-ID: <326677.c2230081986@nixpkgs.nixlore.dev>
In-Reply-To: <326677@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#issuecomment-2230081986
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need, it's just slow. And it'll get skipped anyway due to the insecure dep (freeimage).

On that note, I don't think we should introduce this into nixpkgs. We're trying to get rid of dependency on freeimage, not add more.
