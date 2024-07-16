From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix fetchDeps null handling
Date: Tue, 16 Jul 2024 17:46:52 +0000
Message-ID: <327590.c2231480904@nixpkgs.nixlore.dev>
In-Reply-To: <327590@nixpkgs.nixlore.dev>
References: <327590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327590#issuecomment-2231480904
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still something weird going on if it can't establish a connection.  It should just quietly move on to the next source. 

In any case I'm confident that it's not a result of this change.
