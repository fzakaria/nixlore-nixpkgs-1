From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 18:50:41 +0000
Message-ID: <332229.r2230854641@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#pullrequestreview-2230854641
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I took a look and linux version works for me.

```log
$  nom build .#google-chrome --impure
warning: Git tree '/home/masum/.cache/nixpkgs-review/pr-332229/nixpkgs' is dirty
Finished at 00:17:18 after 4s

❯  ./result/bin/google-chrome-stable --version
Google Chrome 127.0.6533.88 
```

![image](https://github.com/user-attachments/assets/622a2aa6-9817-4601-9d6e-ab1d7ebf2b90)

![image](https://github.com/user-attachments/assets/f015e8bd-2c67-4ab1-b2fa-ba94f8294f0d)

Just gotta leave the approval here, though it would be best to wait for jnsgruk's approval.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
