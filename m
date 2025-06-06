From: "dgramop" <dgramop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdcc: fails build on Darwin
Date: Fri, 06 Jun 2025 06:11:41 +0000
Message-ID: <414147.c2948210382@nixpkgs.nixlore.dev>
In-Reply-To: <414147@nixpkgs.nixlore.dev>
References: <414147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414147#issuecomment-2948210382
X-GitHub-Login: dgramop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solved & backported to 25.05. 24.11 seems to use sdcc 4.4 which likely doesn't have this problem
