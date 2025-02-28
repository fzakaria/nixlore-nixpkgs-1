From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Fri, 28 Feb 2025 17:03:58 +0000
Message-ID: <383904.c2691141775@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2691141775
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd knows something should be restarted but defers it to manual action because it may be disruptive. See this line which is cut off:
```
Feb 27 20:56:59 hpLaptop systemd[1]: docker.socket: Socket unit configuration has changed while unit has been running, and some socket file descriptors have not been opened yet. The so>
```
