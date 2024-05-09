From: "dvtkrlbs" <dvtkrlbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Thu, 09 May 2024 20:56:27 +0000
Message-ID: <284857.c2103407541@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-2103407541
X-GitHub-Login: dvtkrlbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when trying the dev server using clion from you fork i only see this output
```
Using new app-level config directories
mv: replace '/tmp/pid.45506.temp.vmoptions', overriding mode 0444 (r--r--r--)?
```
pressing enter just closes it. and the ide fails to connect about unwrapped binary
removing the file doesnt change anything
