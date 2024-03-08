From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio support for Dell XPS 13 (9320)
Date: Fri, 08 Mar 2024 08:11:25 +0000
Message-ID: <294048.c1985235916@nixpkgs.nixlore.dev>
In-Reply-To: <294048@nixpkgs.nixlore.dev>
References: <294048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294048#issuecomment-1985235916
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, the solution was to run `sudo alsactl init`, finally! Not sure if NixOs could be configured to run this automatically, at least the first time the system is installed… I'm not sure what is the good solution here.
> 
> For reference, I used https://gist.github.com/p-alik/6ed132ffad59de8fcbc4fb10b54d745e to test, see also https://gist.github.com/notgne2/41ec4ce08982d42d803aac2dc485e27d

Issue seems to be solved
