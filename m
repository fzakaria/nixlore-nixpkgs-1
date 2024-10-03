From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefly III: fails while upgrading the system in firefly-iii-maintenance.sh
Date: Thu, 03 Oct 2024 17:50:45 +0000
Message-ID: <344821.c2391991626@nixpkgs.nixlore.dev>
In-Reply-To: <344821@nixpkgs.nixlore.dev>
References: <344821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344821#issuecomment-2391991626
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :wave: 

I had the same issue.

>  Could you try removing /var/lib/firefly-iii/cache/config.php and retrying?

Fixed it for me as well.

I've updated from:

```
[U.]  #015  firefly-iii 6.1.19, 6.1.19-composer-repository -> 6.1.21, 6.1.21-composer-repository
```
