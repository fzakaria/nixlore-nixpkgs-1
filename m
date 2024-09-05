From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module does not autostart
Date: Thu, 05 Sep 2024 18:21:36 +0000
Message-ID: <339865.c2332374112@nixpkgs.nixlore.dev>
In-Reply-To: <339865@nixpkgs.nixlore.dev>
References: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865#issuecomment-2332374112
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After restarting the warning I got about not having access to capsysadmin also disappeared. So what happened was

1. I added sunshine like the bug report above 
2. I accessed the webui, and saw the warnings about capsysadmin
3. enabled capsysadmin and rebuilt, I noticed that the service did not automatically restart
4. I manually restarted the service and the warning seemed to have gone away.

I'm not sure if this is intended but it's _weird_
