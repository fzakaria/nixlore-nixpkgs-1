From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice-still: 24.8.4.2 -> 24.8.5.2
Date: Tue, 18 Mar 2025 09:54:08 +0000
Message-ID: <390808.c2732412365@nixpkgs.nixlore.dev>
In-Reply-To: <390808@nixpkgs.nixlore.dev>
References: <390808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390808#issuecomment-2732412365
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it failed in check phase? 

https://logs.ofborg.org/?key=nixos/nixpkgs.390808&attempt_id=9416a663-50ea-4a85-a35e-79f439326eac

----

On a side note, I was "attempting" to build this in GHA too. (Obviously not a good idea) https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/13915029496/job/38936413087


I managed to get around the insufficient space issue by using [a script](https://github.com/azuwis/actions/blob/4b347f6128a2434b82ffb56678abfee4081453cb/nix/prepare.sh) to clean and combine `/` and `/mnt`.

The job will time out once 6 hrs completes, I wonder if there's a way to set a custom limit? @azuwis
