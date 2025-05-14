From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add a comment explaining why we can't use makeBinaryWrapper yet
Date: Wed, 14 May 2025 01:41:21 +0000
Message-ID: <404788.c2878383072@nixpkgs.nixlore.dev>
In-Reply-To: <404788@nixpkgs.nixlore.dev>
References: <404788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404788#issuecomment-2878383072
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gerg-L yes I thought it through and -- we probably don't care about --run on darwin anyway - native messaging hosts are broken since they assume wrong directory (`~/.mozilla`) so we can land https://github.com/NixOS/nixpkgs/pull/404775
