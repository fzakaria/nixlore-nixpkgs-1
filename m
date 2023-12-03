From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Sun, 03 Dec 2023 22:27:35 +0000
Message-ID: <270522.c1837619866@nixpkgs.nixlore.dev>
In-Reply-To: <270522@nixpkgs.nixlore.dev>
References: <270522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522#issuecomment-1837619866
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO there should be a default value set for `streamingProcesses`, even if that default is not optimal. Exposing the option for people who want to fine-tune their setup is of course desirable, but I believe we should also make it simple for people to spin up an instance without having to fine tune random values like this ahead of time.

How about 4?
