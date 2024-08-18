From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] search: init at 1.0
Date: Sun, 18 Aug 2024 00:03:36 +0000
Message-ID: <334362.c2295034200@nixpkgs.nixlore.dev>
In-Reply-To: <334362@nixpkgs.nixlore.dev>
References: <334362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334362#issuecomment-2295034200
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it's cool that you want to package your project upstream but it does not appear to have any users outside of yourself.

While I'm not aware of any explicit rules regarding this, as a software distribution, we should strive to package software that a significant amount of people actually need/want.  
I'm also not a fan of assigning such a generic name to a package.

I think it'd be better to have this nix expression for building your project in your upstream repo until your project gathers a significant user base. Once that is the case, we can talk about inclusion in Nixpkgs again.
