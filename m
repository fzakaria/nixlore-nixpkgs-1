From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hostname being set too late during bootup causes mismatching log metadata.
Date: Tue, 11 Jun 2024 19:51:55 +0000
Message-ID: <318907.c2161499640@nixpkgs.nixlore.dev>
In-Reply-To: <318907@nixpkgs.nixlore.dev>
References: <318907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318907#issuecomment-2161499640
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll run an experiment to see if `/etc/hostname` even solves my problem or one must use `hostname=`. 

On that note, I also realized there's an equivalent (or slightly harder?) problem with `machine_id` as well :-\.
