From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS module hard dependent on Nginx
Date: Fri, 11 Oct 2024 14:27:46 +0000
Message-ID: <346219.c2407534902@nixpkgs.nixlore.dev>
In-Reply-To: <346219@nixpkgs.nixlore.dev>
References: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219#issuecomment-2407534902
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't test right now but I'm almost certain the following config on your PR will act the same as the one above does currently
```
services.freshrss = {
  enable = true;
  baseUrl = "http://freshrss.example.com";
  authType = "none";
  virtualHost = null;
  pool = null; # null is default, could be left out
};
```
