From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.5 -> 3.2.6
Date: Mon, 29 Jan 2024 03:40:04 +0000
Message-ID: <284669.c1913908263@nixpkgs.nixlore.dev>
In-Reply-To: <284669@nixpkgs.nixlore.dev>
References: <284669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284669#issuecomment-1913908263
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easiest way would be to just reset the commits, commit the changes again, and force-push to your branch. 

```
git reset HEAD~2 
git commit -m "armcord: 3.2.5 -> 3.2.6"
git push origin HEAD --force-with-lease
```

(Assuming you have your fork as origin)
