From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud28: ResourceLocator can not find a web root
Date: Wed, 20 Dec 2023 08:15:13 +0000
Message-ID: <275293.c1864042430@nixpkgs.nixlore.dev>
In-Reply-To: <275293@nixpkgs.nixlore.dev>
References: <275293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275293#issuecomment-1864042430
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some digging I think the change which causes this is nextcloud/server#40898, it changes the way the web root for translation scripts is calculated.

The change requires apps paths to be in the server root since nextcloud does not know about the nginx configuration, maybe there is a workaround?
