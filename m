From: "Talleyrand-34" <Talleyrand-34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JItsi instance built and running but unexpected behaviour on runtime
Date: Sat, 29 Jun 2024 12:27:18 +0000
Message-ID: <322930.c2198142855@nixpkgs.nixlore.dev>
In-Reply-To: <322930@nixpkgs.nixlore.dev>
References: <322930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322930#issuecomment-2198142855
X-GitHub-Login: Talleyrand-34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah, videobridge.openFirewall should probably take care of that, have you trid restarting the videobridge? is there anything interesting in the journal logs?

@Lassulus I forgot to add this that is the warning which full videobrdge log 
```  MucClient.setPresenceExtensions#467: Cannot set presence extension: not connected. ```
There is no error
