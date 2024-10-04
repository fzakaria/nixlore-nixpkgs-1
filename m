From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail.webadmin: 0.1.13 -> 0.1.15
Date: Fri, 04 Oct 2024 22:13:34 +0000
Message-ID: <344151.c2394735994@nixpkgs.nixlore.dev>
In-Reply-To: <344151@nixpkgs.nixlore.dev>
References: <344151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344151#issuecomment-2394735994
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have to run `curl -k -u admin https://yourdomain/api/update/webadmin` afterwards

Yeah saw that also on the release page, but isnt that the button to manually update the web admin inteface? (at least the button points to the same url) 
Doesnt it make it quite obsolete then that we are packaging the webadmin files, if we need to download/update them anyways?

Tho i can confirm that manually updating the web interface via the api does infact unbreak it.
