From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/hocon: separate includes from the following fields
Date: Sat, 28 Jun 2025 15:40:47 +0000
Message-ID: <420239.c3015538854@nixpkgs.nixlore.dev>
In-Reply-To: <420239@nixpkgs.nixlore.dev>
References: <420239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420239#issuecomment-3015538854
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The diff looks good, but I'm not able to test atm

we're already use this as patch in production. our scala project uses [lightbend/config](https://github.com/lightbend/config), which was mentioned in related issue. now parser successfully accepts includes, one from the top-level and one from nested object

what do you think about backporting these changes?
