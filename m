From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: browser login redirect
Date: Sat, 26 Oct 2024 19:46:11 +0000
Message-ID: <338413.r2397348117@nixpkgs.nixlore.dev>
In-Reply-To: <338413@nixpkgs.nixlore.dev>
References: <338413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338413#pullrequestreview-2397348117
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, first things first, I would like to apologize for my **very long** response time. To be honest, I don't have much to say other that I was willing to give a proper test to your PR and as I couldn't succeed to, I just forgot about it 😶.

Now that's said, get back to the PR, shall we! Thanks for bringing back this nice QoL feature. It looks good, and appflowy is still running fine (for what I've tested, at least). However, from what I've come across online it will not be sufficient to implement a proper browser redirection as we would need the OS to be aware that appflowy is the default app to open for this given mime type (as you said on appflowy discord). As far as I'm aware, this will require creating a dedicated nixos module ([see the nixos option](https://search.nixos.org/options?channel=24.05&show=xdg.mime.defaultApplications&from=0&size=50&sort=relevance&type=packages&query=xdg)), this would be awesome if you could make a little one!
