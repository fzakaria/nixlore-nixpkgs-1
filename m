From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM upgrade (?) broke empty password logins
Date: Fri, 22 Mar 2024 09:33:09 +0000
Message-ID: <297920.c2014698873@nixpkgs.nixlore.dev>
In-Reply-To: <297920@nixpkgs.nixlore.dev>
References: <297920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297920#issuecomment-2014698873
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed locally as well on a VM without a bootlaoder. Trying to bisect `nixpkgs`.
