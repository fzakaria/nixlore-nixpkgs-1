From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: 1.2.2 -> 1.3.0
Date: Sun, 21 Apr 2024 08:45:56 +0000
Message-ID: <294275.c2067963591@nixpkgs.nixlore.dev>
In-Reply-To: <294275@nixpkgs.nixlore.dev>
References: <294275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294275#issuecomment-2067963591
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I can't replicate the issue. I have logged out of my account, and in addition removed the following directories just in case:

```
.config/minigalaxy/
.cache/minigalaxy/
.cache/.minigalaxy-wrapped/
.local/share/.minigalaxy-wrapped/
```

Still, when I open up `minigalaxy` for the first time, I am greeted with the login prompt as usual:
![image](https://github.com/NixOS/nixpkgs/assets/5948762/9e81e44a-45fa-4edd-89a5-944bd3fa2431)
