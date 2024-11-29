From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong type types.path for nullable config field.
Date: Fri, 29 Nov 2024 23:18:30 +0000
Message-ID: <360203.c2508728491@nixpkgs.nixlore.dev>
In-Reply-To: <360203@nixpkgs.nixlore.dev>
References: <360203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360203#issuecomment-2508728491
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to PR! Should be `types.nullOr types.path`
