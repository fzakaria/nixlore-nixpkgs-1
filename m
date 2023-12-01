From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doge: move to pkgs/by-name & 3.5.0 -> 3.6.0 & add patch adding a small doge
Date: Fri, 01 Dec 2023 17:35:18 +0000
Message-ID: <267244.c1836514363@nixpkgs.nixlore.dev>
In-Reply-To: <267244@nixpkgs.nixlore.dev>
References: <267244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267244#issuecomment-1836514363
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant with "incredibly hideous formatting" is something like:
```nix
{  meta       =
    with lib;{
    homepage = "https://github.com/Olivia5k/doge"; description = "Wow very terminal doge"; license = lib.licenses.mit; maintainers = with lib.maintainers; [
    Gonzih
    quantenzitrone    ];    mainProgram = "doge";
  };}
```
Like, I'm not going to complain if you tell someone to format their code properly if they commit code like this.
I just don't think you should try to nitpick other peoples code on rules like additional spaces, leading vs trailing commas and stuff like this, that is mostly opinionated.
Until the community has decided on the finalized formatting rules.
