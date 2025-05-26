From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Mon, 26 May 2025 05:33:09 +0000
Message-ID: <389737.c2908582312@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#issuecomment-2908582312
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrabulinski I've rebased this onto *master* and checked whether it still works (it does, running the script will update Zitadel from 2.71.7 to 3.2.0).
Is there anything still blocking this (or any changes you'd like to see before merging)?

Otherwise my suggestion would be to merge this, wait for the bot-created update PR (to 3.2.0), and then handle everything else (primarily checking whether the new version still *works*, at least I can confirm that it *builds* as of now) over in that PR.?

Oh, no worries about any delays by the way, I don't mind.
I just want to make sure that this isn't blocked on my end right now.
