From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php84
Date: Fri, 09 May 2025 15:22:27 +0000
Message-ID: <405580.c2866973152@nixpkgs.nixlore.dev>
In-Reply-To: <405580@nixpkgs.nixlore.dev>
References: <405580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405580#issuecomment-2866973152
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra breaks when I try to search for php84

Just as a general suggestion: the Hydra search is horrible. And it stresses the DB pretty badly. And from experience I can tell you that the search is pretty bad at giving you actual results.

I'd suggest to check the latest jobset evaluation of https://hydra.nixos.org/jobset/nixpkgs/trunk (you can search for job names with the search bar at the top in the jobset eval view).

Anyways...

I'm afraid I can't reproduce it (i.e. ext-fileinfo failing on tests) on three different machines. Anyone else maybe?

Does this fail reproducibly for you?
