From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Mon, 26 Feb 2024 21:57:16 +0000
Message-ID: <291640.c1965369553@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#issuecomment-1965369553
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildDotnetModule: do not run dotnet command using env 

Why not? Why was using `env` added in the first place? (Might be a good idea to answer that in the commit message.)
