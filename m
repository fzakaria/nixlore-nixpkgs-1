From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart-mail: webadmin improperly configured
Date: Thu, 29 May 2025 11:20:13 +0000
Message-ID: <411351.c2919096219@nixpkgs.nixlore.dev>
In-Reply-To: <411351@nixpkgs.nixlore.dev>
References: <411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411351#issuecomment-2919096219
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly removing the extra config node results in a infinite recursion.

@Shawn8901 I've managed to fix the infinite recursion by using `mkIf` instead :)

See #412054
