From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptime-kuma: attempt to write a readonly database
Date: Mon, 09 Dec 2024 18:00:45 +0000
Message-ID: <363663.c2528935403@nixpkgs.nixlore.dev>
In-Reply-To: <363663@nixpkgs.nixlore.dev>
References: <363663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363663#issuecomment-2528935403
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you override the derivation one way or another ? There is a patch that fix this. As far as I can tell (by running the NixOS test), master is not affected by this.

![image](https://github.com/user-attachments/assets/81ae6640-5bd8-46fd-a003-4ccffd86437a)

all i have (right now) is this

I have experimented with patching it to 2.0.0 before but that was sometime ago and i have completely cleaned the /var/lib/uptime-kuma dir since then
