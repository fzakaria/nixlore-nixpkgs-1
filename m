From: "lordkiwiz" <lordkiwiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maltego not launching
Date: Sat, 12 Oct 2024 15:15:46 +0000
Message-ID: <330846.c2408597892@nixpkgs.nixlore.dev>
In-Reply-To: <330846@nixpkgs.nixlore.dev>
References: <330846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330846#issuecomment-2408597892
X-GitHub-Login: lordkiwiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CDaut 
I had the same issue. In my case it was because the config file in my home directory was missing.
Creating the config file is easy though.
`mkdir -p ~/.maltego/v4.7.0/etc`
`touch ~/.maltego/v4.7.0/etc/maltego.conf`

After running the commands maltego starts.
