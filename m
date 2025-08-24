From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-preview: init at 0-unstable-2025-06-26
Date: Sun, 24 Aug 2025 19:17:53 +0000
Message-ID: <420244.r3149478925@nixpkgs.nixlore.dev>
In-Reply-To: <420244@nixpkgs.nixlore.dev>
References: <420244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420244#pullrequestreview-3149478925
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a personal project by you, @niksingh710? Do I read this correctly, it's a variant of the upstream example script in https://github.com/junegunn/fzf/blob/master/bin/fzf-preview.sh with more tools to preview added? 

If so, I'd like to read a bit more on how we know how widely it's used, before possibly merging it. This is due to  

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

in Contributing.md
