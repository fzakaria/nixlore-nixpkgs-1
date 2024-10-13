From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS module hard dependent on Nginx
Date: Sun, 13 Oct 2024 16:20:41 +0000
Message-ID: <346219.c2409038458@nixpkgs.nixlore.dev>
In-Reply-To: <346219@nixpkgs.nixlore.dev>
References: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219#issuecomment-2409038458
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jacekpoz please try it. from point of view this should work:

```
services.freshrss = {
  enable = true;
  baseUrl = "http://freshrss.example.com";
  authType = "none";
  virtualHost = null;
  pool = null;
};
```
