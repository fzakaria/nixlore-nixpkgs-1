From: "Nhasty" <Nhasty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: remove fixed timeout and use notify service type
Date: Thu, 15 Feb 2024 15:55:25 +0000
Message-ID: <288166.c1946389699@nixpkgs.nixlore.dev>
In-Reply-To: <288166@nixpkgs.nixlore.dev>
References: <288166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288166#issuecomment-1946389699
X-GitHub-Login: Nhasty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me on a large database that was not starting before the post start script caused the service to restart.
