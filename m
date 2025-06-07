From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: localized meta
Date: Sat, 07 Jun 2025 04:47:44 +0000
Message-ID: <414570.c2951712152@nixpkgs.nixlore.dev>
In-Reply-To: <414570@nixpkgs.nixlore.dev>
References: <414570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414570#issuecomment-2951712152
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like that solution is more elegant, but worry it might cause issues for applications that expect e.g. description to always be a string. My solution at least preserves backwards compatibility.
