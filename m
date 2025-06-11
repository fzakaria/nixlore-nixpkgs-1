From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 11 Jun 2025 17:03:56 +0000
Message-ID: <408387.c2963564459@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#issuecomment-2963564459
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> insert ventoys key

Right, that uses shim. Put it simply, shim is already signed by Microsoft, which allows it to be loaded. You can enroll keys to shim (which you did for ventoy) and that allowed ventoy to be loaded which is signed by that key. 

I am not sure how you can even install NixOS to be honest, without disabling Secureboot first.
