From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ki: init at 0-unstable-2023-11-08
Date: Wed, 24 Apr 2024 06:23:35 +0000
Message-ID: <301701.c2074158879@nixpkgs.nixlore.dev>
In-Reply-To: <301701@nixpkgs.nixlore.dev>
References: <301701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301701#issuecomment-2074158879
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything I should do like rebase on top of the main branch or should I just be patient?

you don't have to do this, but in this case maybe just do it to get the tests to rerun? doesn't seem like the failure is actually related to this? only obvious thing that might be working against this. otherwise, sometimes it just takes a while to get things moving. having the biggest package repo comes at a cost

nice 1st pr though :+1: cleaner than most of mine :p
