From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix build with libxml2 2.12
Date: Mon, 08 Jan 2024 11:56:27 +0000
Message-ID: <279418.c1880861591@nixpkgs.nixlore.dev>
In-Reply-To: <279418@nixpkgs.nixlore.dev>
References: <279418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279418#issuecomment-1880861591
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it might be that mapserver just has bad platform detection or something. I can reproduce the same error with `clangStdenv` on master. I retract my objection.
