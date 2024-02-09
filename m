From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: init at 0.1.2-unstable-2023-11-16
Date: Fri, 09 Feb 2024 08:46:52 +0000
Message-ID: <286320.rc1484024115@nixpkgs.nixlore.dev>
In-Reply-To: <286320.rc1483482782@nixpkgs.nixlore.dev>
References: <286320@nixpkgs.nixlore.dev> <286320.rc1483482782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286320#discussion_r1484024115
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +buildGoModule {
> +  pname = "gokey";
> +  version = "0.1.2-unstable-2023-11-16";
> +  src = fetchFromGitHub {

appreciate you talking time for your contribution and your time to respond to me review.

> Sure but a loose esthetic convention should not waste real people's time

there are numerous reviews where people ask for such changes

>  It seems like a personal nit

nothing personal, I am just restating what I have observed in other reviews

> If it's important to nixpkgs, it should be a formatter running in CI auto-fixing it,

there is an ongoing effort to do just that, until then it's a bit on per reviewer bases

> Also, you could have mentioned it in your initial comments or just fixed it since I allowed edits.

I have many PR's to review, so sometimes I don't have time to provide full feedback, I understand your position though.

as per allowing edits, I personally feel like editing someone else work is even more intrusive, not all people understand implications.

> Instead, you even took the time to seek out some of my past PR

I often have to check past PR's to get a better understanding, in this case it revealed that common formatting was adhered to before, so I wasn't sure why this PR is different.

> Seems like a lot of effort for two whitespace characters.

that I can agree with, but nixpkgs is a huge project, and we all have to adhere to certain expectations.

> Please reconsider that mindset.

I am sorry you feel that way, lets hope I've clarified things a bit, and lets hope we keep making contributions to nixpkgs!
