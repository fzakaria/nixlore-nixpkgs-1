From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Tue, 19 Dec 2023 19:54:18 +0000
Message-ID: <274212.c1863389057@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1863389057
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to find the link structure of todesktop but couldn't find it, so thank you, @mdehollander! I also thought it would be nice to have an update script for the Morgen app, so I spent a few hours trying to implement it. I tested it, and it should work (the update script did the final update to 3.1.3). It definitely was a steep learning curve, and the todesktop API is not the nicest (head requests return a 404, and I had to figure out how to get the request headers of a GET request without downloading the file.)  But all good now :) Feel free to give me feedback on my update script.

@WolfangAukang I think it's ready to merge now.
