From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Tue, 02 Jan 2024 16:12:30 +0000
Message-ID: <274212.c1874229651@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1874229651
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, one more question. With the introduction of the waybackmachine mechanism, the update script I created is now broken, as it can't save the new morgen version in the waybackmachine automatically. I could now do one of the following: 
a. disable the updateScript but keep it in the repository until the 500 error is resolved and we can use the new link structure - as it will start working as soon as that happens.
b. update the updateScript to save the new version automatically in the waybackmachine (but I think I would need another package as a point of reference)
c. remove the updateScript entirely, though I would hate to let my efforts go to waste.
